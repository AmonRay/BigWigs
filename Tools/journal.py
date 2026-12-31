"""Compare client journal spell references to the imported DBM encounter modules.

This is an offline inventory, not a way to infer cooldowns from spell icons.
"""
import argparse
import csv
from collections import Counter, defaultdict
from pathlib import Path
import sys
sys.dont_write_bytecode = True
from lupa.lua51 import LuaRuntime
from reborn_journal import read
from test import load_addons
from dbm_source import revision

ROOT = Path(__file__).resolve().parents[2]


def journal(text):
    # The client ships declarative tables. Keep them separate from the test UI
    # and provide no globals, game APIs, Python callbacks or Lua libraries.
    if not text.lstrip().startswith('JOURNALINSTANCE = {'):
        raise ValueError('Expected a Reborn Generated_EncounterJournal.lua file')
    lua = LuaRuntime(register_eval=False, register_builtins=False)
    data = lua.table()
    lua.eval("""function(code, data)
        local f = assert(loadstring(code, '@Generated_EncounterJournal.lua'))
        setfenv(f, data)
        debug.sethook(function() error('Unexpected code in journal') end, '', 5000000)
        f()
        debug.sethook()
    end""")(text, data)
    return data


def inventory():
    # Keep both faction variants. Never match a spell by its ID alone across
    # unrelated bosses. Regular and keystone modules have separate names.
    modules = defaultdict(set)
    refs = defaultdict(lambda: defaultdict(set))
    events = set()
    for faction in ('Alliance', 'Horde'):
        lua = load_addons('ruRU', faction=faction, inventory=True)
        for m in lua.globals().R.list.values():
            key = m.addon.modId + '/' + m.id
            mobs = {v for v in m.mobs.values() if v and v != 99999}
            if m.main:
                mobs.add(m.main)
            for mob in mobs:
                modules[mob].add(key)
            for spell, flags in (m.journal or {}).items():
                refs[key][spell].update(flags.keys())
            for group in (m.events, m.combatEvents, m.shortEvents):
                for event, ids in group.items():
                    if event.startswith('SPELL_'):
                        for spell in ids:
                            if isinstance(spell, int) and spell > 0:
                                refs[key][spell].add('event')
                                events.add(spell)
    print('Distinct registered SPELL_* IDs across modules:', len(events))
    return modules, refs


def compare(data, modules, refs):
    # The field offsets come from the client's FrameXML/Utils/C_EncounterJournal.lua.
    sections = defaultdict(list)
    for section in data.JOURNALENCOUNTERSECTION.values():
        sections[section[7]].append(section)
    for group_id, encounters in data.JOURNALENCOUNTER.items():
        instance = data.JOURNALINSTANCE[group_id]
        for encounter in encounters.values():
            eid = encounter[1]
            mobs = {v[8] for v in data.JOURNALENCOUNTERCREATURE[eid].values() if v[8]}
            candidates = sorted({key for mob in mobs for key in modules.get(mob, ())})
            base = [instance[1].strip(), instance[7], encounter[2], eid, encounter[10],
                    ', '.join(map(str, sorted(mobs))), ', '.join(candidates)]
            for s in sections[eid]:
                if not s[5] and not s[6]:
                    continue
                ids = {s[5], s[6]} - {0}
                hits = {key: set().union(*(refs[key].get(i, ()) for i in ids)) for key in candidates}
                matched = sorted(key for key in hits if hits[key])
                flags = set().union(*hits.values())
                status = 'Совпадение ID' if matched else 'Проверить ID' if candidates else 'Нет совпадения NPC'
                yield base + [s[1], s[2], s[5] or '', s[6] or '', s[15], status, ', '.join(matched),
                              *('да' if flag in flags else '' for flag in ('timer','warning','event','sound','yell'))]


HEADER = ['Зона', 'Карта', 'Встреча', 'ID встречи', 'Маска встречи', 'NPC журнала', 'Модули по NPC',
          'Раздел', 'Способность', 'Описание ID', 'Иконка ID', 'Маска раздела', 'Сверка', 'Модули по NPC и ID',
          'Таймер', 'Предупреждение', 'Событие', 'Звук', 'Чат']


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('client', type=Path, help='Reborn folder or exported Generated_EncounterJournal.lua')
    parser.add_argument('--output', type=Path, default=ROOT/'EncounterJournal.csv')
    args = parser.parse_args()
    version, text = read(args.client)
    data = journal(text)
    commit = revision(ROOT/'BigWigs/BigWigs.toc')
    if commit != revision(ROOT/'LittleWigs/LittleWigs.toc'):
        raise ValueError('DBM revisions differ')
    print(version, 'DBM', commit)
    rows = sorted(compare(data, *inventory()), key=lambda r: (r[0],r[2],r[3],r[7]))
    expected = {s[1] for s in data.JOURNALENCOUNTERSECTION.values() if s[5] or s[6]}
    if not rows or len(rows) != len(expected) or {r[7] for r in rows} != expected:
        raise ValueError('Unexpected journal section layout')
    with args.output.open('w', encoding='utf-8-sig', newline='') as f:
        writer = csv.writer(f, delimiter=';')
        writer.writerow(HEADER + ['Клиент','DBM'])
        writer.writerows(r + [version, commit] for r in rows)
    print('Encounters with spell references:', len({r[3] for r in rows}),
          'with a matching NPC:', len({r[3] for r in rows if r[6]}))
    print(len(rows), 'sections:', dict(Counter(r[12] for r in rows)))
    print('Sections with a timer reference:', sum(bool(r[14]) for r in rows))
    print(args.output.resolve())


if __name__ == '__main__':
    main()
