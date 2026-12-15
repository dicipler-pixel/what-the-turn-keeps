"""Run from an unmodified extracted copy. Nothing is downloaded."""
import sys,subprocess,os
from pathlib import Path
if not __debug__ or os.environ.get('PYTHONOPTIMIZE'):
    raise SystemExit("Run without optimization so all checks are active")
for name in ['wall.py','sheet_verify.py','probe_disk_verify.py','atom.py']:
    print('===',name,flush=True)
    subprocess.run([sys.executable,'-B',name],check=True,cwd=Path(__file__).resolve().parent)
print('All four programs finished.')
