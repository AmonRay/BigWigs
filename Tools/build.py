"""Build the three Reborn addon folders. Installing never replaces a different file."""
import argparse
import sys
sys.dont_write_bytecode=True
from dbm_source import digest, revision, snapshot
from pathlib import Path
from shutil import copyfile
from tempfile import TemporaryDirectory
from zipfile import ZipFile, ZIP_DEFLATED
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
SOURCES = {'BigWigs': ROOT/'BigWigs', 'LittleWigs': ROOT/'LittleWigs',
           '!InnK-Libs': ROOT/'!InnK-Libs'/'!InnK-Libs'}


def scripts(f):
    if f.suffix == '.xml':
        for node in ET.parse(f).getroot().iter():
            if 'file' in node.attrib and node.tag.split('}')[-1] in ('Script','Include'):
                yield from scripts(f.parent / node.attrib['file'].replace('\\','/'))
    elif f.suffix == '.toc':
        for entry in f.read_text('utf-8-sig').splitlines():
            entry = entry.strip()
            if entry and not entry.startswith('#'):
                yield from scripts(f.parent / entry.replace('\\','/'))
    else:
        yield f

def collect():
    files = {}
    for addon, folder in SOURCES.items():
        toc = folder / (addon+'.toc')
        assert '## Interface: 50400' in toc.read_text('utf-8-sig')
        loaded = set(scripts(toc))
        for f in loaded:
            assert f.is_relative_to(folder) and f.is_file(), f
        if addon != '!InnK-Libs':
            assert not (folder/'Libs').exists() and not (folder/'Plugins'/'Libs').exists()
            assert set((folder/'Encounters').glob('*.lua')) == {f for f in loaded if f.parent.name=='Encounters'}
        for f in folder.rglob('*'):
            rel = f.relative_to(folder)
            if not f.is_file() or rel.parts[0] in {'.git','Tools'}:
                continue
            if addon != '!InnK-Libs' and f not in loaded and f != toc:
                if rel.parts[0]=='Media':
                    if f.suffix.lower() not in {'.blp','.tga','.ogg','.txt','.otf'}:
                        continue
                elif not f.name.startswith('DBM-'):
                    continue
            files[addon+'/'+rel.as_posix()] = f.read_bytes()
    return files

def verify_dbm(db):
    n = 0
    for folder in (SOURCES['BigWigs'], SOURCES['LittleWigs']):
        for manifest in folder.glob('DBM-*.sha256'):
            for line in manifest.read_text('utf-8-sig').splitlines():
                expected, path = line.split('  ',1)
                assert digest(db/path)==expected, path
                n += 1
    print('DBM source files verified:',n)
    # Checking the input hashes alone would not detect a hand-edited timer.
    # Generate a second copy, including TOC entries, away from both checkouts.
    from import_sirus import main as generate
    with TemporaryDirectory(prefix="bigwigs-verify-") as name:
        target = Path(name)
        for addon in ("BigWigs", "LittleWigs"):
            (target/addon).mkdir()
            toc = SOURCES[addon]/(addon+".toc")
            copyfile(toc,target/addon/toc.name)
        generate(db,revision(SOURCES['BigWigs']/'BigWigs.toc'),target)
        for f in target.rglob('*'):
            if f.is_file():
                rel=f.relative_to(target)
                if digest(f)!=digest(ROOT/rel):
                    raise ValueError(f'Generated content differs from DBM: {rel}')
        print("Regenerated encounter files, locales, roles and manifests match")

def build(files):
    out = ROOT/'sirus-reborn.zip'
    with ZipFile(out,'w',compression=ZIP_DEFLATED,compresslevel=9) as z:
        for path, data in sorted(files.items()):
            z.writestr(path,data)
    with ZipFile(out) as z:
        assert set(z.namelist()) == set(files)
        for path,data in files.items():
            assert z.read(path)==data,path
    print(out,len(files),'files,',out.stat().st_size,'bytes')

def install(files, target):
    if not target.is_dir() or target.name.lower()!='addons':
        raise ValueError(f'Provide the existing Interface/AddOns directory: {target}')
    for path, data in files.items():
        f = target/path
        if not f.resolve().is_relative_to(target.resolve()):
            raise ValueError(f)
        if f.exists() and f.read_bytes()!=data:
            raise FileExistsError(f)
    for path,data in files.items():
        f = target/path
        f.parent.mkdir(parents=True,exist_ok=True)
        if not f.exists():
            with f.open('xb') as output:
                output.write(data)
        assert f.read_bytes()==data,f
    print('Installed and verified',len(files),'files in',target)

if __name__=='__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--verify-dbm',action='store_true')
    parser.add_argument('--install',type=Path)
    args = parser.parse_args()
    ref=revision(SOURCES['BigWigs']/'BigWigs.toc')
    if ref != revision(SOURCES['LittleWigs']/'LittleWigs.toc'):
        raise ValueError('BigWigs and LittleWigs were generated from different DBM commits')
    if args.verify_dbm:
        with snapshot(ref) as (db,_):
            verify_dbm(db)
    files = collect()
    build(files)
    if args.install: install(files,args.install)
