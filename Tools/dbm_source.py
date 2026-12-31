"""Resolve the DBM snapshot independently of either installed game."""
from contextlib import contextmanager
import hashlib
from pathlib import Path
import re
import subprocess
from tempfile import TemporaryDirectory

REMOTE = 'https://github.com/InnK-Addons/DBM_For_Sirus'
TOC_FIELD = '## X-DBM-Source: '

def digest(path):
    # The repository stores LF, while Git on Windows can check out CRLF.
    return hashlib.sha256(path.read_bytes().replace(b'\r\n', b'\n')).hexdigest()

def revision(toc):
    for line in toc.read_text('utf-8-sig').splitlines():
        if line.startswith(TOC_FIELD+REMOTE+'/tree/'):
            value=line.rsplit('/',1)[1]
            if re.fullmatch('[a-f0-9]{40}', value):
                return value
    raise ValueError(f'No pinned DBM revision in {toc}')

@contextmanager
def snapshot(ref):
    if ref != 'main' and not re.fullmatch('[a-f0-9]{40}',ref):
        raise ValueError('Expected main or a full DBM_For_Sirus commit hash')
    with TemporaryDirectory(prefix='bigwigs-dbm-') as name:
        db=Path(name)
        def git(*args):
            return subprocess.check_output(['git','-C',name,'-c','core.autocrlf=false',
                                            '-c','core.eol=lf',*args],text=True).strip()
        git('init','-q')
        git('fetch','-q','--depth=1',REMOTE+'.git',ref)
        git('checkout','-q','--detach','FETCH_HEAD')
        commit=git('rev-parse','HEAD')
        if ref!='main' and ref!=commit:
            raise ValueError('Unexpected DBM revision')
        print(REMOTE+'/tree/'+commit)
        yield db,commit
