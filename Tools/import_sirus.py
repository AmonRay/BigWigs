"""Import PvE modules from the official DBM_For_Sirus main branch or a pinned commit."""
import argparse
import sys
sys.dont_write_bytecode=True
from dbm_source import REMOTE, TOC_FIELD, digest, snapshot
import json
import re
from pathlib import Path
from shutil import copyfile

ROOT = Path(__file__).resolve().parents[2]
HEADER = '-- Adapted for BigWigs sirus-reborn from DBM_For_Sirus by Accidev and contributors. See DBM-license.txt.\n'
def put(path, text):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding='utf-8', newline='\n')

def read(path):
    return path.read_text('utf-8-sig')

def lua(value):
    if isinstance(value, list):
        return '{' + ', '.join(map(lua, value)) + '}'
    return json.dumps(value, ensure_ascii=False)

def active(text):
    return re.sub(r'--\[\[.*?\]\]|--[^\n]*', '', text, flags=re.S)

def locales(core,bw):
    out = [HEADER,'local DBM = BigWigs.Sirus\nlocal DBM_CORE_L, DBM_COMMON_L = DBM.L, DBM.CL\n']
    for lang in ['en', 'ru']:
        text = read(core / f'localization.{lang}.lua')
        # No DBM menus, update prompts or unrelated system timers.
        out.append('do\n' if lang == 'en' else 'if GetLocale() == "ruRU" then\n')
        out.append('local L = DBM_CORE_L\n')
        out.append(re.search(r'^local prewarnOption.*$',text,re.M)[0]+'\n')
        expressions = r'^L\.(?:AUTO_(?:ANNOUNCE_TEXTS|SPEC_WARN_TEXTS|TIMER_TEXTS|ANNOUNCE_OPTIONS|YELL_OPTION_TEXT|ICONS_OPTION_TARGETS|ARROW_OPTION_TEXT)|SCENARIO_STAGE|SPEED_CLEAR_TIMER_TEXT|TIMER_RESPAWN|GENERIC_TIMER_\w+|NORMAL_MODE\d*|HEROIC_MODE\d*|HARD_MODE|RAID_DOWN(?:_NR|_L)?|OPTION_TIMER_COMBAT|OPTION_CATEGORY_DROPDOWNS|UNKNOWN|MIN|SEC)\b'
        for match in re.finditer(expressions+r'[^=\n]*=\s*(?:\{[^\n]*\n.*?^\}|[^\n]*)', text, re.M | re.S):
            out.append(match[0]+'\n')
        common = read(core / f'commonlocal.{lang}.lua')
        out.append(common[common.index('local CL ='):]+'\nend\n')
    out.append(read(core / 'modules/objects/Localization.lua'))
    out.append('\nlocal function dungeon(...)\n'+read(core / 'modules/Dungeons.lua').replace(
        'C_ChallengeMode.GetActiveChallengeMapID()', 'DBM:ChallengeID(mod, id)')+'\nend\ndungeon("BigWigs", DBM)\n')
    put(bw / 'Sirus/Localization.lua',''.join(out))
    # Retain the WotLK specializations and shared spec IDs from Sirus.
    raw = active(read(core / 'modules/SpecRole.lua'))
    rows = [HEADER,'local specRoleTable = {\n']
    for spec,flags in re.findall(r'^\s*\[(\d+)\] = \{(.*?)\}',raw,re.S|re.M):
        if int(spec) < 1000:
            rows.append('\t['+spec+'] = {'+', '.join(x.strip().rstrip(',') for x in flags.splitlines() if x.strip())+'},\n')
    rows.append('}\n')
    rows += [s+'\n' for s in re.findall(r'specRoleTable\[\d+\] = specRoleTable\[\d+\]',raw)]
    assert len(rows)>20
    put(bw / 'Sirus/Roles.lua',''.join(rows)+'BigWigs.Sirus.specs = specRoleTable\n')
    source = ['localization.en.lua','localization.ru.lua','commonlocal.en.lua','commonlocal.ru.lua',
              'modules/objects/Localization.lua','modules/Dungeons.lua','modules/SpecRole.lua']
    put(bw / 'DBM-core.sha256',''.join(f'{digest(core/name)}  DBM-Core/{name}\n' for name in source))

def pack(name, meta, files):
    def field(key, ru=False):
        key = 'X-DBM-Mod-'+key
        return meta.get(key+'-ruRU' if ru else key,meta.get(key,''))
    def split(key, ru=False):
        return [v.strip() for v in field(key, ru).split(',') if v.strip()]
    def localized(key):
        return 'ru and '+lua(split(key,True))+' or '+lua(split(key))
    rows = [HEADER, 'local DBM = BigWigs.Sirus\nlocal ru = GetLocale() == "ruRU"\n',
            'local DBT, DBM_CORE_L, DBM_COMMON_L = DBM.Bars, DBM.L, DBM.CL\n',
            'local C_GUID = DBM.GUID\n',
            'local GetNumRaidMembers, IsRaidLeader, IsRaidOfficer = DBM.RaidSize, DBM.Leader, DBM.Officer\n',
            'local UnitMana, UnitManaMax = UnitMana or UnitPower, UnitManaMax or UnitPowerMax\n',
            'local SendChatMessage, SetRaidTarget, CancelUnitBuff = DBM.Chat, DBM.Mark, DBM.CancelBuff\n',
            'local pack = DBM:Pack({\n',
            f'  modId = {lua(name)}, kind = {lua(field("Type"))},\n',
            f'  name = ru and {lua(field("Name",True))} or {lua(field("Name"))},\n',
            f'  mapId = {lua(list(map(int,split("MapID"))))},\n',
            f'  zone = {localized("LoadZone")},\n  subTabs = {localized("SubCategories")},\n',
            f'  zonesEN = {lua(split("LoadZone"))}, zonesRU = {lua(split("LoadZone",True))},\n',
            '})\n']
    audit = []
    for path in files:
        data = read(path)
        rel = path.relative_to(next(p for p in path.parents if p.name == name)).as_posix()
        audit.append((name+'/'+rel, digest(path)))
        # DBM's two XML widgets track durations directly, outside NewTimer.
        if path.name in ('LichKingFrame.lua','KalecgosFrame.lua'):
            source = active(data)
            boss = re.search(r'DBM:GetModByName\("(\w+)"\)', source)[1]
            seconds, = re.findall(r'^\s*timer\s*=\s*(\d+)\s*$', source, re.M)
            rows.append(f'\n-- {rel}\nDBM:GetModByName({lua(boss)}).targetDuration = {int(seconds)}\n')
            continue
        # Keep each file's original varargs, private locals, event callbacks and early returns.
        rows.append('\n-- '+rel+'\ndo\nlocal function loadModule(...)\n')
        if 'GetWorldStateUIInfo(' in data:
            rows.append('local GetWorldStateUIInfo = DBM.WorldStateInfo\n')
        rows.append('\n'.join(line.rstrip() for line in data.splitlines()))
        rows.append('\nend\nloadModule(pack.modId, pack.private)\nend\n')
    return ''.join(rows),audit

def main(db,commit,root=ROOT):
    bw,lw=root/'BigWigs',root/'LittleWigs'
    core = db/'DBM-Core'
    assert (core/'DBM-Core.toc').is_file(), db
    todo = {bw:[],lw:[]}
    for toc in sorted(db.glob('DBM-*/*.toc')):
        meta = dict(re.findall(r'^## (.+?): *(.*)$', read(toc), re.M))
        kind = meta.get('X-DBM-Mod-Type')
        if kind not in ('RAID','PARTY') and toc.stem != 'DBM-WorldEvents':
            continue
        paths = [toc.parent / s.strip() for s in read(toc).splitlines()
                 if s.strip().lower().endswith('.lua') and not s.strip().startswith('#')]
        target = bw if kind=='RAID' else lw
        data,audit = pack(toc.stem,meta,paths)
        audit.append((toc.relative_to(db).as_posix(),digest(toc)))
        todo[target].append((toc.stem[4:]+'.lua',data,audit))
    assert all(todo.values())
    locales(core,bw)
    for folder,packs in todo.items():
        dest = folder/'Encounters'
        copyfile(core/'license.txt',folder/'DBM-license.txt')
        manifest, hashes = [], []
        for file,data,audit in packs:
            put(dest/file,data)
            manifest.append('Encounters\\'+file)
            hashes.extend(f'{h}  {path}' for path,h in audit)
        for old in dest.glob('*.lua'):
            if read(old).startswith(HEADER) and 'Encounters\\'+old.name not in manifest:
                old.unlink()
        put(folder/'DBM-sources.sha256','\n'.join(hashes)+'\n')
        toc = folder/(folder.name+'.toc')
        prefix = read(toc).split('# Sirus modules')[0]
        origin = TOC_FIELD+REMOTE+'/tree/'+commit
        if TOC_FIELD in prefix:
            prefix=re.sub(r'^## X-DBM-Source: .+$',origin,prefix,flags=re.M)
        else:
            prefix=prefix.replace('## Version: sirus-reborn','## Version: sirus-reborn\n'+origin)
        put(toc,prefix+'# Sirus modules\n'+'\n'.join(manifest)+'\n')
        print(folder.name,len(packs),'packs,',len(hashes),'files')
if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--revision',default='main',help='main or a full commit SHA')
    with snapshot(parser.parse_args().revision) as (db,commit):
        main(db,commit)
