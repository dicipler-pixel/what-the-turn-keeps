# Reproduce the paper

Run all commands from the repository root unless a different folder is shown. Python 3.12.16 on Linux produced the saved results. Tests run offline after dependencies are installed.

## One exact check with no dependencies

```sh
python checks/exact.py
```

Compare with [exact.txt](results/exact.txt). Both signs should pass. The original-axis fractions must be 16/41 and 25/41. This test also covers the crossing and the reactive sheet control.

## Full numerical replay

Use a clean Python 3.12 environment. On Windows, use `.venv\Scripts\python.exe` in place of `.venv/bin/python` below.

```sh
python -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
.venv/bin/python -B checks/run.py
```

Keep assertions enabled. A successful run exits zero and ends with `All four programs finished.` Compare with [replay.txt](results/replay.txt). Last digits of floating-point residuals can vary between machines. The four scripts use the versions in [requirements.txt](requirements.txt). They read no external research files.

| Script | Inputs and checks | Reference result |
|---|---|---|
| [wall.py](checks/wall.py) | 1,001 magnitudes × two signs × two models, 10,000 random lossless tensors (seed 1371), 17,999 angles, nine integrations | Maximum paired-sheet residual 4.44 × 10⁻¹⁶. The ratio of the two integrals is 0.8979235013. |
| [sheet_verify.py](checks/sheet_verify.py) | 10,000 real and 10,000 complex cases (seed 271828), plus a pair with opposite real Hall signs | Largest coefficient error below 4 × 10⁻¹⁴ on the reference run. The script reconstructs the imaginary part via the correlation product, equivalent to the quotient in Proposition 2 for consistent data. |
| [probe_disk_verify.py](checks/probe_disk_verify.py) | 2,000 passive sheets and 2,000 unrestricted draws (seeds 137 and 138) | 337 unrestricted draws passed a single absorption check while failing a circular bound. This fraction depends on the sampling scheme. |
| [atom.py](checks/atom.py) | Six theoretical thresholds for Mg, Al and Si, a point-nucleus comparison and a graphene calculation | Aluminium misses the measured inverse coupling by about +17.4 ppm. The energy endpoints are arithmetic checks, not confidence intervals. |

The calculations test the equations and counterexamples. They do not establish experimental feasibility, priority or a formal proof.

## Rebuild the paper

The [PDF](paper/What-the-Turn-Keeps.pdf) is supplied for reading. To compile the [Typst source](paper/Turn.typ) with the included [figure](paper/crossing.svg), use Libertinus Serif and DejaVu Sans.

```sh
.venv/bin/python -m pip install typst==0.15.2
.venv/bin/python -c "import typst; typst.compile('paper/Turn.typ', output='paper/Turn.pdf')"
```

The new file is `paper/Turn.pdf`. Compare the nine pages visually. PDF metadata, content credentials and font availability can affect bytes.

Optional figure regeneration with [plot.py](paper/plot.py) overwrites the SVG. Use a working copy. The plot uses analytic functions and Matplotlib 3.10.8.

```sh
.venv/bin/python -m pip install matplotlib==3.10.8
(cd paper && ../.venv/bin/python plot.py)
```

## Verify the supplied snapshot

Before regenerating any files, run `python checks/verify_files.py` from the root. The [SHA-256 manifest](SHA256SUMS) covers the supplied files except itself. It detects file differences relative to this copy. Record the Git commit separately when reporting results.
