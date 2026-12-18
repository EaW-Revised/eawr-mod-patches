"""Tech levels for the multiplayer campaigns (mp_campaigns.py calls prepare()).

In the single-player campaigns the human's research sets the tech level of every other faction: each Tech_Levels_*_WW.xml
holds a SET_TECH_LEVEL event per faction and level. With several human seats that would let one player's research raise
the other players. For multiplayer:

  * each seat's tech file (Tech_Levels_<F>_WW_MP.xml, the name the Lore multiplayer plots already use) keeps only the
    seat's own research events; every SET_TECH_LEVEL event is removed;
  * a seat's plot also loads EAWR_Tech_Push_MP.xml and EAWR_Tech_Push.lua: when a seat reaches level N the script raises
    every faction that is not human and is below N to N. Nobody is ever lowered, and human seats are never touched.
    The raise itself is a story event with a SET_TECH_LEVEL reward, the one mechanism the mods already use.

prepare() returns a function mapping a seat plot file name to the multiplayer plot to use (the same name when the plot
loads no tech file, as in the casual campaigns)."""
import re
import sys
from pathlib import Path

PUSH_SCRIPT = "EAWR_Tech_Push"
PUSH_PLOT = "EAWR_Tech_Push_MP.xml"
LEVELS = (2, 3, 4, 5)
FACTIONS = ("Rebel", "Empire", "Underworld", "CIS", "Republic", "Sith", "Mandalorians", "Hapan", "Cartels", "CSA",
            "Warlords")
TECH_REF = re.compile(rb"(Research/Story/)(Tech_Levels_\w+?)(\.xml)", re.I)
EVENT = re.compile(rb"[ \t]*<Event Name=\"([^\"]+)\">.*?</Event>[ \t]*\r?\n?", re.S)


def push_plot_xml():
    out = ['<?xml version="1.0" ?>', "<Story>", "",
           "\t<!-- EAWR patch: loaded by every multiplayer seat. The own events tell EAWR_Tech_Push.lua that this seat"
           " reached a level;",
           "\t     the other events are what the script triggers to raise a faction that is not human. -->"]
    for n in LEVELS:
        out += ['\t<Event Name="EAWR_Own_Tech_%d">' % n, "\t\t<Event_Type>STORY_TECH_LEVEL</Event_Type>",
                "\t\t<Event_Param1>%d</Event_Param1>" % n, "\t</Event>"]
    for f in FACTIONS:
        for n in LEVELS:
            out += ['\t<Event Name="EAWR_Raise_%s_%d">' % (f, n), "\t\t<Event_Type>STORY_GENERIC</Event_Type>",
                    "\t\t<Event_Param1>EAWR_TECH_%s_%d</Event_Param1>" % (f, n),
                    "\t\t<Reward_Type>SET_TECH_LEVEL</Reward_Type>", "\t\t<Reward_Param1>%s</Reward_Param1>" % f,
                    "\t\t<Reward_Param2>%d</Reward_Param2>" % n, "\t</Event>"]
    out += ["", "</Story>", ""]
    return "\r\n".join(out).encode("ascii")


def own_only(data, name, note):
    """The tech file without its SET_TECH_LEVEL events."""
    removed = []

    def drop(match):
        if b"SET_TECH_LEVEL" in match.group(0):
            removed.append(match.group(1).decode())
            return b""
        return match.group(0)
    fixed = EVENT.sub(drop, data)
    own = [m.group(1).decode() for m in EVENT.finditer(fixed) if b"STORY_TECH_LEVEL" in m.group(0)]
    if not removed or not own:
        sys.exit("mp_tech: %s: expected SET_TECH_LEVEL events to remove and own tech events to keep (%d, %d)"
                 % (name, len(removed), len(own)))
    for gone in removed:                                      # nothing may wait for an event that is gone
        if re.search(rb"<Prereq>\s*" + re.escape(gone.encode()) + rb"\s*</Prereq>", fixed):
            sys.exit("mp_tech: %s: an event still waits for the removed %s" % (name, gone))
    note("%-34s %d cross-faction tech events removed, %d own events kept" % (name, len(removed), len(own)))
    return fixed


def prepare(out, chain_files, note=print):
    out = Path(out)
    plots = chain_files("data", "xml")
    research = chain_files("data", "xml", "research", "story")
    made_tech, made_plot = {}, {}
    rdir = out / "Data" / "Xml" / "Research" / "Story"
    rdir.mkdir(parents=True, exist_ok=True)
    (rdir / PUSH_PLOT).write_bytes(push_plot_xml())

    def tech_name(stem):
        mp = stem + "_MP"
        if mp not in made_tech:
            src = research.get((stem + ".xml").lower())
            if src is None:
                sys.exit("mp_tech: no %s.xml in the mods" % stem)
            (rdir / (mp + ".xml")).write_bytes(own_only(src.read_bytes(), mp + ".xml", note))
            made_tech[mp] = True
        return mp

    def seat_plot(plot):
        low = plot.lower()
        if low in made_plot:
            return made_plot[low]
        src = plots.get(low)
        if src is None:
            sys.exit("mp_tech: plot %s not found in the mods" % plot)
        data = src.read_bytes()
        found = list(TECH_REF.finditer(data))
        if not found:
            made_plot[low] = plot
            return plot
        if len(found) != 1:
            sys.exit("mp_tech: %s loads %d tech files, expected one" % (plot, len(found)))
        stem = found[0].group(2).decode()
        data = TECH_REF.sub(lambda m: m.group(1) + tech_name(stem).encode() + m.group(3), data, count=1)
        line = re.search(rb"[ \t]*<Active_Plot>\s*Research/Story/" + re.escape(tech_name(stem).encode()) + rb"\.xml\s*</Active_Plot>[ \t]*\r?\n", data)
        eol = b"\r\n" if b"\r\n" in data else b"\n"
        add = (b"\t<Lua_Script>" + PUSH_SCRIPT.encode() + b"</Lua_Script>" + eol +
               b"\t<Active_Plot>Research/Story/" + PUSH_PLOT.encode() + b"</Active_Plot>" + eol)
        data = data[:line.end()] + add + data[line.end():]
        new = "Story_Plots_EAWR_MP_" + re.sub(r"^Story_Plots_", "", plot, flags=re.I)
        (out / "Data" / "Xml" / new).write_bytes(data)
        made_plot[low] = new
        return new
    return seat_plot
