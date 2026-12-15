"""Compare distributed files to SHA256SUMS without third-party packages."""
from hashlib import sha256
from pathlib import Path

root = Path(__file__).resolve().parents[1]
seen = set()
for row in (root / 'SHA256SUMS').read_text(encoding='utf-8').splitlines():
    expected, name = row.split('  ', 1)
    file = (root / name).resolve()
    if not file.is_relative_to(root) or file in seen or not file.is_file():
        raise SystemExit(f'Missing, duplicate or out-of-tree file: {name}')
    seen.add(file)
    if sha256(file.read_bytes()).hexdigest() != expected:
        raise SystemExit(f'SHA-256 mismatch: {name}')
if not seen:
    raise SystemExit('Empty manifest')
print(f'PASS  {len(seen)} files match SHA256SUMS')
