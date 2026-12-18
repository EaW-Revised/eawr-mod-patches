"""Generates the multiplayer versions of the Remake single-player campaigns (build_patch.py calls build()).

One multiplayer entry per single-player campaign file, written to Campaigns_EAWR_MP.xml and registered in a
CampaignFiles.xml. The single-player campaigns stay exactly as the mods ship them.

Every single-player file has one entry per human faction ("start"). The human's own start is handicapped on purpose
(its forces and credits are cut), so a multiplayer entry never uses it:

  * Starting_Forces: each faction takes its holdings from the start in which it is NOT the human (the one with the
    most Starting_Forces lines). A planet claimed by two factions goes to the faction with fewer planets; Pirates
    never win a planet from a faction.
  * Credits: each faction keeps the highest value any start where it is not the human gives it. Underworld, CIS and
    Republic are raised to at least MAJOR_FLOOR. The minor factions and Pirates are left as the mods give them.
  * Every faction that has a start in the file is a lobby seat (its human story plot, as in the mods' own multiplayer
    campaign). A seat set to AI in the lobby runs the AI the faction has where it is not the human (GC_EmpireAi, ...);
    the mods' SandboxHuman is inert, so those seats would never build or move. Every other faction runs its normal AI and normal story plot from the Grand campaign,
    also where the single-player file switches it off (GC_PiratesAi, missing plots).
  * Everything else (planet list, trade routes, home planets, victory conditions) is the base entry unchanged.
"""
import collections
import re
import sys
from pathlib import Path

import mp_tech

OUT_NAME = "Campaigns_EAWR_MP.xml"
MAJOR_FLOOR = 30000
FLOOR_FACTIONS = ("Underworld", "CIS", "Republic")
SKIP = ("5StandardAI", "6StandardCasual", "Sandbox", "Story_Missions")   # owner: testing / beginner / cheats cover it
FACTION_ORDER = ["Rebel", "Empire", "Underworld", "CIS", "Republic", "Sith", "Mandalorians", "Hapan", "Cartels", "CSA",
                 "Warlords", "Pirates"]
STORY_TAGS = {"Rebel": "Rebel_Story_Name", "Empire": "Empire_Story_Name", "Underworld": "Underworld_Story_Name"}
FACTION_KEYED = ("Starting_Credits", "Starting_Tech_Level", "Max_Tech_Level")


def _inner(tag, text):
    return [m.strip() for m in re.findall(r"<%s>(.*?)</%s>" % (tag, tag), text, re.S)]


def _strip_comments(text):
    return re.sub(r"<!--.*?-->", "", text, flags=re.S)


class Entry:
    def __init__(self, name, raw):
        self.name, self.raw = name, raw
        body = _strip_comments(raw)
        self.human = re.search(r"<Starting_Active_Player>\s*(\w+)", body).group(1)
        self.forces = collections.defaultdict(list)          # faction -> [inner text]
        for line in _inner("Starting_Forces", body):
            parts = [p.strip() for p in line.split(",")]
            if len(parts) >= 3 and parts[0]:
                self.forces[parts[0]].append(", ".join(parts))
        self.credits, self.tech, self.max_tech = {}, {}, {}
        for tag, store in (("Starting_Credits", self.credits), ("Starting_Tech_Level", self.tech),
                           ("Max_Tech_Level", self.max_tech)):
            for line in _inner(tag, body):
                f, _, v = (p.strip() for p in line.partition(","))
                if v.lstrip("-").isdigit():
                    store[f] = int(v)
        self.story = {}                                      # faction -> plot file
        for tag, plot in re.findall(r"<(\w+)_Story_Name>\s*([^<\s]+)", body):
            if tag != "Story":
                self.story[tag] = plot
        for fac, plot in re.findall(r"<Story_Name>\s*(\w+)\s*,\s*([^<\s]+)", body):
            self.story[fac] = plot
        self.ai = dict((a, c) for a, c in re.findall(r"<AI_Player_Control>\s*(\w+)\s*,\s*(\w+)", body))

    def planets(self, faction):
        return {l.split(",")[1].strip() for l in self.forces.get(faction, [])}


def parse_file(path):
    text = Path(path).read_bytes().decode("latin-1").replace("\r\n", "\n")
    return [Entry(n, b) for n, b in re.findall(r'<Campaign Name="([^"]+)">(.*?)</Campaign>', text, re.S)]


def _region_replace(raw, tags, new_block, indent):
    """Replaces the run of lines from the first to the last line holding one of <tags> by new_block. Comments and
    blank lines inside the run go; any other tag inside it is kept after the new block."""
    lines = raw.split("\n")
    hit = [i for i, l in enumerate(lines) if any("<%s>" % t in l for t in tags)]
    if not hit:
        sys.exit("mp_campaigns: no %s line in the base entry" % "/".join(tags))
    first, last = hit[0], hit[-1]
    run = [l for l in lines[first:last + 1] if not any("<%s>" % t in l for t in tags)]
    rest = [l for l in _strip_comments("\n".join(run)).split("\n") if l.strip()]
    lines[first:last + 1] = [indent + b for b in new_block] + rest
    return "\n".join(lines)


def derive(entries, minor_ref, report):
    """Chooses, per faction, the state a multiplayer start gets. Returns dict with forces, credits, tech, seats."""
    seats = [e.human for e in entries]
    facs = set()
    for e in entries:
        facs |= set(e.forces) | set(e.credits)
    chosen = {}
    for f in facs:
        cands = [e for e in entries if e.human != f] or entries
        best = max(cands, key=lambda e: len(e.forces.get(f, [])))
        chosen[f] = best
    # planet conflicts
    claim = collections.defaultdict(list)
    for f, e in chosen.items():
        for p in e.planets(f):
            claim[p].append(f)
    forces = {f: list(chosen[f].forces.get(f, [])) for f in facs}
    n_planets = {f: len(chosen[f].planets(f)) for f in facs}
    for planet, owners in sorted(claim.items()):
        if len(owners) < 2:
            continue
        real = [f for f in owners if f != "Pirates"]
        if "Pirates" in owners and real:
            winner = sorted(real, key=lambda f: (n_planets[f], FACTION_ORDER.index(f) if f in FACTION_ORDER else 99))[0]
        else:
            winner = sorted(owners, key=lambda f: (n_planets[f], FACTION_ORDER.index(f) if f in FACTION_ORDER else 99))[0]
        for f in owners:
            if f != winner:
                forces[f] = [l for l in forces[f] if l.split(",")[1].strip() != planet]
        report.append("planet %s claimed by %s -> %s" % (planet, "/".join(owners), winner))
    credits, tech, max_tech = {}, {}, {}
    for f in facs:
        non_human = [e for e in entries if e.human != f] or entries
        vals = [e.credits[f] for e in non_human if f in e.credits]
        if vals:
            credits[f] = max(vals)
        if f in FLOOR_FACTIONS and credits.get(f, 0) < MAJOR_FLOOR:
            report.append("credits %s %s -> %d" % (f, credits.get(f, "none"), MAJOR_FLOOR))
            credits[f] = MAJOR_FLOOR
        if f in chosen[f].tech:
            tech[f] = chosen[f].tech[f]
        if f in chosen[f].max_tech:
            max_tech[f] = chosen[f].max_tech[f]
    return {"forces": forces, "credits": credits, "tech": tech, "max_tech": max_tech, "seats": seats,
            "chosen": {f: chosen[f].human for f in chosen}}


def build_entry(entries, minor_ref, name, report, seat_plot_of=lambda plot, carrier: plot):
    base = next((e for e in entries if e.human == "Empire"), entries[0])
    d = derive(entries, minor_ref, report)
    raw = base.raw
    ind = "\t\t"
    order = lambda f: FACTION_ORDER.index(f) if f in FACTION_ORDER else 99

    forces_block = []
    for f in sorted(d["forces"], key=order):
        forces_block.append("<!-- %s: %d lines, from the start where %s is not the human (%s) -->"
                            % (f, len(d["forces"][f]), f, d["chosen"][f]))
        forces_block += ["<Starting_Forces>%s</Starting_Forces>" % l for l in d["forces"][f]]
    raw = _region_replace(raw, ("Starting_Forces",), forces_block, ind)

    cred_block = []
    for f in sorted(set(d["credits"]) | set(d["tech"]) | set(d["max_tech"]), key=order):
        if f in d["credits"]:
            cred_block.append("<Starting_Credits> %s, %d </Starting_Credits>" % (f, d["credits"][f]))
        if f in d["tech"]:
            cred_block.append("<Starting_Tech_Level> %s, %d </Starting_Tech_Level>" % (f, d["tech"][f]))
        if f in d["max_tech"]:
            cred_block.append("<Max_Tech_Level> %s, %d </Max_Tech_Level>" % (f, d["max_tech"][f]))
    raw = _region_replace(raw, FACTION_KEYED, cred_block, ind)

    # seats: the factions that have a start here; their plot is the one they run as the human of that start
    seat_plot = {e.human: e.story.get(e.human) for e in entries}
    carrier = min(seat_plot, key=order)              # the one seat that runs the once-only galaxy scripts
    story_block, ai_block = [], []

    def seat_ai(f):
        """The AI a seat runs when its lobby slot is set to AI: what the faction has in the starts where it is not the
        human. SandboxHuman is inert (no economy, build or attack goals), so it is never used."""
        for e in entries:
            ai = e.ai.get(f)
            if e.human != f and ai and ai not in ("SandboxHuman", "GC_PiratesAi"):
                return ai
        ai = minor_ref["ai"].get(f)
        if ai and ai not in ("SandboxHuman", "GC_PiratesAi"):
            return ai
        sys.exit("mp_campaigns: %s: no working AI for seat %s" % (name, f))
    for f in sorted(set(base.ai) | set(base.story) | set(seat_plot), key=order):
        if f == "Pirates":
            continue
        if f in seat_plot and seat_plot[f]:
            plot, ai = seat_plot_of(seat_plot[f], f == carrier), seat_ai(f)
        else:
            plot, ai = minor_ref["story"].get(f), minor_ref["ai"].get(f)
            if plot is None or ai is None:
                sys.exit("mp_campaigns: %s: no normal plot/AI for %s in the reference campaign" % (name, f))
        story_block.append(("<%s>%s</%s>" % (STORY_TAGS[f], plot, STORY_TAGS[f])) if f in STORY_TAGS
                           else "<Story_Name>%s, %s </Story_Name>" % (f, plot))
        ai_block.append("<AI_Player_Control> %s, %s </AI_Player_Control>" % (f, ai))
    ai_block.append("<AI_Player_Control> Pirates, %s </AI_Player_Control>" % base.ai.get("Pirates", "GC_PiratesAi"))
    raw = _region_replace(raw, ("Rebel_Story_Name", "Empire_Story_Name", "Underworld_Story_Name", "Story_Name"),
                          story_block, ind)
    raw = _region_replace(raw, ("AI_Player_Control",), ai_block, ind)

    raw = re.sub(r"<Starting_Active_Player>.*?</Starting_Active_Player>",
                 "<Starting_Active_Player>Hostile</Starting_Active_Player>\n%s<Is_Multiplayer>Yes</Is_Multiplayer>" % ind,
                 raw, count=1, flags=re.S)
    raw, n = re.subn(r"(<Campaign_Set>\s*)(\S+?)(\s*</Campaign_Set>)", r"\g<1>\g<2>_MP\g<3>", raw, count=1)
    if n != 1:
        sys.exit("mp_campaigns: %s: no Campaign_Set" % name)
    return '\t<Campaign Name="%s">%s</Campaign>' % (name, raw), d


VALHALLA_MINORS = ("Sith", "Mandalorians", "Hapan", "Cartels", "CSA", "Warlords")


def enable_valhalla_minors(out, winners, minor_ref, note=print):
    """Single-player Valhalla switches the six minor factions off (GC_PiratesAi, no minor plots). Writes the file with
    their normal AI and plots, taken from the Grand campaign like the multiplayer entries. Nothing else changes."""
    src = winners["campaigns_imperial_web_way_valhalla.xml"]
    text = src.read_bytes().decode("latin-1")
    changed = []

    def fix(match):
        block = match.group(0)
        for f in VALHALLA_MINORS:
            ai, plot = minor_ref["ai"].get(f), minor_ref["story"].get(f)
            if ai is None or plot is None:
                sys.exit("mp_campaigns: Valhalla: no normal AI/plot for %s in the Grand campaign" % f)
            block, n = re.subn(r"(<AI_Player_Control>\s*%s\s*,\s*)GC_PiratesAi(\s*</AI_Player_Control>)" % f,
                               r"\g<1>%s\g<2>" % ai, block)
            if n:
                changed.append(f)
            if not re.search(r"<Story_Name>\s*%s\s*," % f, block):
                last = list(re.finditer(r"[ \t]*<Story_Name>.*?</Story_Name>[ \t]*(\r?\n)", block))[-1]
                line = "\t\t<Story_Name>%s, %s </Story_Name>%s" % (f, plot, last.group(1))
                block = block[:last.end()] + line + block[last.end():]
        return block

    text = re.sub(r"<Campaign Name=.*?</Campaign>", fix, text, flags=re.S)
    if not changed:
        sys.exit("mp_campaigns: Valhalla: found no GC_PiratesAi minor to switch on")
    xdir = Path(out) / "Data" / "Xml"
    xdir.mkdir(parents=True, exist_ok=True)
    (xdir / src.name).write_bytes(text.encode("latin-1"))
    note("Campaigns_Imperial_Web_Way_Valhalla.xml  minor AI and plots switched on (%d AI lines)" % len(changed))


def build(out, chain_files, note=print):
    """Writes out/Data/Xml/Campaigns_EAWR_MP.xml and out/Data/Xml/CampaignFiles.xml. chain_files("data","xml")
    gives the winning file of every name; the Grand campaign is the reference for the normal minor AI and plots."""
    winners = chain_files("data", "xml")
    sources = sorted((low, p) for low, p in winners.items()
                     if low.startswith("campaigns_imperial_web_way_") and not any(s.lower() in low for s in SKIP))
    grand = parse_file(winners["campaigns_imperial_web_way_4grand.xml"])
    minor_ref = {"story": {}, "ai": {}}       # faction -> its normal plot / AI: from a Grand start where it is not the human
    for f in FACTION_ORDER:
        e = next((e for e in grand if e.human != f and (f in e.story or f in e.ai)), None)
        if e is not None:
            if f in e.story:
                minor_ref["story"][f] = e.story[f]
            if f in e.ai:
                minor_ref["ai"][f] = e.ai[f]
    enable_valhalla_minors(out, winners, minor_ref, note)
    text = ['<?xml version="1.0"?>', "<Campaigns>",
            "\t<!-- EAWR patch: multiplayer versions of the single-player campaigns, generated by build_patch.py"
            " (mp_campaigns.py). The single-player campaigns are untouched. -->"]
    names = set()
    seat_plot_of = mp_tech.prepare(out, chain_files, note)
    for low, path in sources:
        entries = parse_file(path)
        if not entries:
            continue
        stem = re.sub(r"(?:_(?:Rebel|Imperial|Underworld|CIS|Republic|Sith))+$", "", entries[0].name)
        name = "%s_MP" % stem
        if name in names:
            sys.exit("mp_campaigns: two campaigns would both be called %s" % name)
        names.add(name)
        report = []
        xml, d = build_entry(entries, minor_ref, name, report, seat_plot_of)
        text.append("")
        text.append("\t<!-- %s: starts %s -->" % (low.replace("campaigns_imperial_web_way_", "").replace(".xml", ""),
                                                   ", ".join(d["seats"])))
        text.append(xml)
        note("%-34s seats %-34s %s" % (name, ",".join(d["seats"]), "; ".join(report) or "no conflicts"))
    text.append("</Campaigns>")
    xdir = Path(out) / "Data" / "Xml"
    xdir.mkdir(parents=True, exist_ok=True)
    (xdir / OUT_NAME).write_bytes(("\n".join(text) + "\n").replace("\n", "\r\n").encode("latin-1"))
    files = winners["campaignfiles.xml"].read_bytes().decode("latin-1").replace("\r\n", "\n")
    if OUT_NAME in files:
        sys.exit("mp_campaigns: the chain's CampaignFiles.xml already lists %s" % OUT_NAME)
    files, n = re.subn(r"(\t<File>Campaigns_Dummies\.xml</File>)", r"\1\n\t<File>%s</File>" % OUT_NAME, files, count=1)
    if n != 1:
        sys.exit("mp_campaigns: CampaignFiles.xml has no Campaigns_Dummies.xml line to put the new file after")
    (xdir / "CampaignFiles.xml").write_bytes(files.replace("\n", "\r\n").encode("latin-1"))
    note("CampaignFiles.xml: %s registered" % OUT_NAME)
