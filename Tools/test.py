from pathlib import Path
import sys
sys.dont_write_bytecode=True
from build import scripts
from lupa.lua51 import LuaRuntime

root=Path(__file__).resolve().parents[2]
lib=root/'!InnK-Libs/!InnK-Libs'
if __name__=='__main__' and len(sys.argv)>1:
    root=Path(sys.argv[1])
    lib=root/'!InnK-Libs'
tests=Path(__file__).parent
def load_addons(locale, little=True, faction="Alliance", inventory=False):
    lua=LuaRuntime(unpack_returned_tuples=True)
    env=lua.globals()
    env.locale=locale
    env.band=lambda x,y:int(x)&int(y)
    env.bor=lambda x,y:int(x)|int(y)
    env.lshift=lambda x,y:int(x)<<int(y)
    def load(f,*args):
        return lua.compile(f.read_text('utf-8-sig'), name='@'+f.name)(*args)
    load(tests/'client.lua')
    env.faction=faction
    enabled={'LibStub','CallbackHandler-1.0','AceDB-3.0','AceDBOptions-3.0','AceTimer-3.0','LibSharedMedia-3.0',
             'LibSpellRange-1.0','LibRangeCheck-2.0','LibDataBroker-1.1','LibDBIcon-1.0','LibSink-2.0','AceGUI-3.0-SharedMediaWidgets','AceGUI-3.0','AceConfig-3.0'}
    # Use one private namespace for FW init, its timer factory and public API.
    fw=lua.eval('{Pool={}, CLEU={}, UI={}}')
    for f in scripts(lib/'!InnK-Libs.toc'):
        lua.compile(f.read_text('utf-8-sig'), name='@'+f.name)
        if any(name in f.parts for name in enabled) and f.stem!='AceConfigCmd-3.0':
            if f.stem=='AceConfig-3.0': continue
            load(f,'!InnK-Libs',lua.table())
        elif f.relative_to(lib).as_posix() in ('FW/Init.lua','FW/Libs/InnK-FW-TimerBar.lua','FW/API.lua'):
            load(f,'!InnK-Libs',fw)
    load(tests/'timerbars.lua')
    for name in (['BigWigs','LittleWigs'] if little else ['BigWigs']):
        ns=lua.table()
        for f in scripts(root/name/(name+'.toc')):
            if inventory and name=='BigWigs' and f.parent.name=='Encounters':
                load(tests/'inventory.lua')
                inventory=None
            load(f,name,ns)
        env.fire('ADDON_LOADED',name)
    env.fire('PLAYER_LOGIN')
    lua.execute('R=BigWigs.Sirus; assert(DBM==nil and DBT==nil); print(GetLocale(), faction, #R.list, #R.AddOns)')
    return lua

def run(locale, little=True, faction="Alliance"):
    lua=load_addons(locale, little, faction)
    def load(f):
        lua.compile(f.read_text('utf-8-sig'), name='@'+f.name)()
    if not little:
        lua.execute('assert(#R.AddOns==26 and R.mods.LordMarrowgar and not R.mods.Loken); SlashCmdList.bw("test"); SlashCmdList.bw("stop")')
        return
    load(tests/'commands.lua')
    load(tests/'scenarios.lua')
    load(tests/'exercise.lua')
if __name__=="__main__":
    run('ruRU', little=False)
    for locale in ['ruRU','enUS']:
        for faction in ['Alliance','Horde']: run(locale, faction=faction)
