#!/usr/bin/env python3
"""Builds the updated EAWR-Remake4-Patch (all unit filter scripts on EawrTray). Reads the Workshop mods and a base
patch folder (default: the EAWR-Remake4-Patch folder next to this script), writes only under --out (and a zip beside it).
Run: python build_patch.py --workshop <steamapps/workshop/content/32470> --out <new folder>/EAWR-Remake4-Patch

Beside the filter block appended to the filter scripts, three data fixes the per-player filters need:
  - the filter plots lose the script-driven forced presses of the filter buttons (they press on every co-op seat of a
    side; the block sets the lit state itself). The plots' FORCE_CLICK_GUI_To_Space stays: the engine presses the
    clicking seat only (#10521);
  - Factions_Minors.xml: Is_Playable false for the minor factions, so the multiplayer roster does not offer them;
  - the multiplayer campaigns: Campaigns_EAWR_MP.xml, one entry per single-player campaign built from the mods' own
    entries (see mp_campaigns.py for the rules), registered in CampaignFiles.xml;
  - the Rebel unit table of the newest submod gets its missing closing brace (the Rebel filter script dies without it);
  - PGBase.lua: the newest submod's copy, which the chain loads, gets the three count functions that only the older
    submod's copy has. That submod's asteroid build evaluation calls one of them, and the AI built nothing on
    asteroids without it (#10503);
  - GameConstants.xml: the winning copy with Space_Guard_Range 2000 -> 750, stock's value (#10815);
  - Guidialogs.rc: the Holdout submod's copy with the player rows 4-8 of the LAN and the internet lobby uncommented (the
    mods ship them commented out, so the lobbies show three rows)."""
import argparse, hashlib, re, shutil, sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import mp_campaigns   # the multiplayer campaigns, generated from the mods' own single-player ones

WORKSHOP = SHIPPED = None   # set from the command line
CHAIN = ["1770851727", "2794270450", "3229239424"]   # later wins, as in the game chain
HERE = Path(__file__).resolve().parent

def lower_map(folder):
    return {p.name.lower(): p for p in folder.iterdir() if p.is_file()} if folder.is_dir() else {}

def chain_files(*parts):
    """lower name -> winning file of one Data folder over the mod chain (later wins)."""
    found = {}
    for mod in CHAIN:
        folder = WORKSHOP / mod
        for part in parts:
            folder = next((p for p in folder.iterdir() if p.name.lower() == part), folder / part) if folder.is_dir() else folder / part
        found.update(lower_map(folder))
    return found

def remove_forced_presses(out):
    event = re.compile(rb'[ \t]*<Event Name="FORCE_CLICK_GUI_[^"]*">.*?</Event>[ \t]*\r?\n', re.S)
    pressed = re.compile(rb"<Reward_Param1>\s*b_filters_[a-z]+\s*</Reward_Param1>")
    for low, path in sorted(chain_files("data", "xml").items()):
        if not (low.startswith("filter_") and low.endswith(".xml")):
            continue
        data = path.read_bytes()
        count = [0]
        def drop(match):
            if not pressed.search(match.group(0)):
                return match.group(0)
            if b"STORY_AI_NOTIFICATION" not in match.group(0):
                return match.group(0)
            count[0] += 1
            return b""
        fixed = event.sub(drop, data)
        if count[0]:
            (out / "Data" / "Xml" / path.name).write_bytes(fixed)
            print(f"{path.name:32s} {count[0]} forced presses removed")

def fix_rebel_table(out):
    path = chain_files("data", "scripts", "library")["libunittable_ww_r.lua"]
    data = path.read_bytes()
    broken = re.compile(rb'(UnitName = "Kota_Redeemer",\s*IsBuildable = false,\s*Category = "SpaceBuildings",[ \t]*\r?\n)'
                        rb'(?=\s*--\**SPACE CAPITALS)')
    eol = b"\r\n" if b"\r\n" in data else b"\n"
    fixed, count = broken.subn(lambda m: m.group(1) + b"    }," + eol, data)
    if count != 1 or fixed.count(b"{") != fixed.count(b"}"):
        print(f"{path.name}: the missing brace is not there as expected; left to the mod ({count} match)")
        return
    dest = out / "Data" / "Scripts" / "Library"
    dest.mkdir(parents=True, exist_ok=True)
    (dest / path.name).write_bytes(fixed)
    print(f"{path.name:32s} closing brace after Kota_Redeemer added")

PGBASE_SOURCES = {  # mod -> SHA-256 of the Data/Scripts/Library/PGBase.lua this step was checked against
    "3229239424": "a494f4ae830781e7e30122c9dce4013cc1313f16b2cf979f1f5e42b78aabf29c",
    "2794270450": "893c6e25268480531a6a3462c783002c7d917869882ad7cb91ef91349ff01c70",
}
PGBASE_ADDED = (b"FindAllObjectsForTypesAndPlayerWithAllies", b"GetObjectCountForPlayer", b"GetObjectCountForPlayerAndAllies")

def add_library_functions(out):
    sources = {}
    for mod, digest in PGBASE_SOURCES.items():
        path = WORKSHOP / mod / "Data" / "Scripts" / "Library" / "PGBase.lua"
        data = path.read_bytes() if path.is_file() else b""
        if hashlib.sha256(data).hexdigest() != digest:
            sys.exit(f"PGBase.lua of mod {mod} is not the file this patch was made for (mod update?): check it and {path}")
        sources[mod] = data
    base, donor = sources["3229239424"], sources["2794270450"]
    block = [b"-- EAWR patch (#10503): these three functions are copied unchanged from the older submod's PGBase.lua.",
             b"-- Its asteroid build evaluation needs them and this file, which the game loads first, has none of them."]
    for name in PGBASE_ADDED:
        head = rb"(?m)^function " + name + rb"\("
        if re.search(head, base):
            sys.exit(f"PGBase.lua already defines {name.decode()}: the patch step is out of date")
        found = re.findall(rb"(?ms)" + head + rb".*?^end(?=\r?$)", donor)
        if len(found) != 1:
            sys.exit(f"expected exactly one {name.decode()} in the donor PGBase.lua, found {len(found)}")
        block += [b"", found[0]]
    block += [b"-- end of EAWR patch"]
    dest = out / "Data" / "Scripts" / "Library"
    dest.mkdir(parents=True, exist_ok=True)
    eol = b"\r\n" if b"\r\n" in base else b"\n"
    lead = eol if base.endswith(b"\n") else eol + eol
    (dest / "PGBase.lua").write_bytes(base + lead + eol.join(block) + eol)
    print("PGBase.lua " + ", ".join(n.decode() for n in PGBASE_ADDED) + " added")

GUARD_RANGE_OLD, GUARD_RANGE_NEW = b"2000", b"750"

def shorten_guard_range(out):
    """The winning GameConstants.xml with Space_Guard_Range 2000 -> 750 (stock FoC's value), every other byte as
    before: large ships guard and follow from much too far away in Remake (owner, #10815). Starts from the patch's
    own copy when it ships one (it already adds Max_Build_Queue), else from the chain's winner."""
    own = lower_map(out / "Data" / "Xml").get("gameconstants.xml")
    path = own or chain_files("data", "xml")["gameconstants.xml"]
    data = path.read_bytes()
    if GUARD_RANGE_NEW in re.findall(rb"<Space_Guard_Range>\s*(\d+)\s*</Space_Guard_Range>", data):
        print(f"{path.name:32s} Space_Guard_Range already {GUARD_RANGE_NEW.decode()}")
        return
    tag = re.compile(rb"(<Space_Guard_Range>\s*)" + GUARD_RANGE_OLD + rb"(\s*</Space_Guard_Range>)")
    fixed, count = tag.subn(rb"\g<1>" + GUARD_RANGE_NEW + rb"\g<2>", data)
    if count != 1:
        sys.exit(f"{path}: expected one Space_Guard_Range of {GUARD_RANGE_OLD.decode()}, found {count}")
    (out / "Data" / "Xml" / path.name).write_bytes(fixed)
    print(f"{path.name:32s} Space_Guard_Range {GUARD_RANGE_OLD.decode()} -> {GUARD_RANGE_NEW.decode()}"
          f" (from {'the patch' if own else path.parent.parent.parent.name})")

LOBBY_ROW_IDS = re.compile(rb"IDC_(?:PLAYER_(?:NAME|FACTION|COLOR|TEAM)|ACCEPT_PLAYER|STATUS_PLAYER)_[4-8]\b")
LOBBY_DIALOGS = {b"IDD_LAN_STAGING_DIALOG": 25, b"IDD_INTERNET_STAGING_DIALOG": 30}   # dialog -> commented row controls (the internet one also has the status icons)
LOBBY_ROW_KINDS = (b"COMBOBOX", b"CONTROL", b"LTEXT", b"RTEXT", b"CTEXT", b"PUSHBUTTON", b"EDITTEXT", b"DEFPUSHBUTTON", b"GROUPBOX")

def restore_lobby_rows(out):
    """Guidialogs.rc with the multiplayer lobby's player rows 4-8 live again. The Remake mods ship the name, faction,
    color, team and accept controls of those rows commented out, so the lobby shows three rows. Only the controls of
    rows 4-8 are uncommented (// and one space removed, continuation lines too); every other byte stays. Starts from
    the chain's winner (the Holdout submod's copy), never from the patch's own copy."""
    folder = out / "Data" / "Resources" / "Guidialog"
    path = chain_files("data", "resources", "guidialog")["guidialogs.rc"]   # always the mods' own, so a rebuild is repeatable
    lines = path.read_bytes().split(b"\n")
    restored, live, inside, per_dialog = 0, False, None, {}
    for i, line in enumerate(lines):
        bare = line.rstrip(b"\r")
        head = re.match(rb"^(IDD_\w+)\s+DIALOGEX\b", bare)
        if head:
            inside = head.group(1) if head.group(1) in LOBBY_DIALOGS else None
        if inside is None:
            continue
        match = re.match(rb"^(\s*)// (\s*)(\S.*)$", bare)
        if match and match.group(2) == b"" and match.group(3).split(None, 1)[0] in LOBBY_ROW_KINDS:
            live = bool(LOBBY_ROW_IDS.search(match.group(3)))   # a control line starts here
            if live:
                lines[i] = match.group(1) + match.group(3) + line[len(bare):]
                restored += 1
                per_dialog[inside] = per_dialog.get(inside, 0) + 1
        elif live and bare.lstrip().startswith(b"//"):          # its continuation line
            lines[i] = re.sub(rb"^(\s*)// ?", rb"\1", bare, count=1) + line[len(bare):]
        else:
            live = False
    if per_dialog != LOBBY_DIALOGS:
        sys.exit(f"{path}: expected commented lobby row controls {LOBBY_DIALOGS} (5 rows x name, faction, color, team, accept"
                 f"{', status' if len(LOBBY_DIALOGS) > 1 else ''}), found {per_dialog}")
    folder.mkdir(parents=True, exist_ok=True)
    (folder / "Guidialogs.rc").write_bytes(b"\n".join(lines))
    print(f"{path.name:32s} lobby player rows 4-8 restored in {len(per_dialog)} dialogs ({restored} controls, from {path.parents[3].name})")

KEEP_PLAYABLE = ("Dummy_1", "Dummy_2", "Dummy_3", "Dummy_4")   # unnamed placeholders: left as the mods have them

def hide_minor_factions(out):
    """Factions_Minors.xml with <Is_Playable> false for every minor faction. The multiplayer campaign roster (like
    the single-player faction list) offers exactly the factions marked playable; Pirates and the Hutt Invaders are
    false and never appear. The minors stay normal AI players in the campaigns: Pirates work the same way. CIS,
    Republic and Sith are not in this file and stay selectable (Sith is a seat in the Standard campaign)."""
    path = chain_files("data", "xml")["factions_minors.xml"]
    data = path.read_bytes()
    count = [0]
    def block(match):
        if match.group(1) is None or match.group(1).decode() in KEEP_PLAYABLE:   # a comment, or a placeholder
            return match.group(0)
        fixed, n = re.subn(rb"(<Is_Playable>\s*)[Tt]rue(\s*</Is_Playable>)", rb"\g<1>False\g<2>", match.group(0))
        count[0] += n
        return fixed
    fixed = re.sub(rb'<!--.*?-->|<Faction Name="([^"]+)">.*?</Faction>', block, data, flags=re.S)   # comments stay as they are
    if count[0] == 0:
        sys.exit(f"{path}: no playable minor faction found; the file changed (mod update?)")
    (out / "Data" / "Xml" / path.name).write_bytes(fixed)
    print(f"{path.name:32s} {count[0]} minor factions no longer selectable (Is_Playable false), from {path.parent.parent.parent.name}")

def without_tray_block(data):
    """A script of an already built patch without the appended filter block, so that a rebuild adds it once."""
    found = re.search(rb"(?m)^-- -{20,}\r?\n-- EAWR build-tray filter", data)
    return data[:found.start()] if found else data

def main():
    global WORKSHOP, SHIPPED
    ap = argparse.ArgumentParser(); ap.add_argument("--out", required=True, type=Path)
    ap.add_argument("--workshop", required=True, type=Path, help="the steamapps/workshop/content/32470 folder")
    ap.add_argument("--base", type=Path, default=HERE / "EAWR-Remake4-Patch", help="patch folder to start from")
    args = ap.parse_args(); out = args.out
    WORKSHOP, SHIPPED = args.workshop, args.base
    if not WORKSHOP.is_dir() or not SHIPPED.is_dir():
        sys.exit("--workshop or --base is not a folder")
    if out.exists() and any(out.iterdir()):
        sys.exit(f"{out} is not empty")
    block = (HERE / "eawr_tray_block.lua").read_text(encoding="utf-8")
    winners = {}   # lower name -> (source path, label)
    for mod in CHAIN:
        story = WORKSHOP / mod / "Data" / "Scripts" / "Story"
        story = next((p for p in story.parent.iterdir() if p.name.lower() == "story"), story) if story.parent.is_dir() else story
        for low, path in lower_map(story).items():
            if low.startswith("unit_filter_") and low.endswith(".lua"):
                winners[low] = (path, mod)
    shipped_story = SHIPPED / "Data" / "Scripts" / "Story"
    # The shipped patch's own Empire Web Way script carries the owner's Piett fix: it stays the base.
    for low, path in lower_map(shipped_story).items():
        if low == "unit_filter_ww_e.lua":
            winners[low] = (path, "shipped-patch")
    # everything else of the shipped patch is copied unchanged
    shutil.copytree(SHIPPED, out, ignore=shutil.ignore_patterns("UNIT_FILTER_*", "Unit_Filter_*",
                                                              # the friend's proof of concept; replaced by mp_campaigns.py
                                                              "Campaigns_Imperial_Web_Way_GCW.xml", "Story_Plots_*_Web_Way_Full_MP.xml",
                                                              "Campaigns_EAWR_MP.xml",
                                                              # its comma fix is in the submod itself since 2026-12-21; never
                                                              # carry the old copy over from an older patch folder
                                                              "Conquer_Enemy_Planet.lua"))
    dest = out / "Data" / "Scripts" / "Story"; dest.mkdir(parents=True, exist_ok=True)
    for low, (path, mod) in sorted(winners.items()):
        data = without_tray_block(path.read_bytes())
        eol = b"\r\n" if b"\r\n" in data else b"\n"
        add = block.replace("\r\n", "\n").encode("utf-8").replace(b"\n", eol)
        (dest / path.name).write_bytes(data.rstrip(b"\r\n") + eol + add)
        print(f"{path.name:32s} from {mod}")
    remove_forced_presses(out)
    mp_campaigns.build(out, chain_files)
    hide_minor_factions(out)
    fix_rebel_table(out)
    add_library_functions(out)
    shorten_guard_range(out)
    restore_lobby_rows(out)
    print(shutil.make_archive(str(out), "zip", out.parent, out.name))

main()
