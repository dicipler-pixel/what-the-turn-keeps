# Review the half-power test

[Paper](paper/What-the-Turn-Keeps.pdf) · [Numerical checks](REPRODUCE.md) · [Open a review issue](https://github.com/dicipler-pixel/what-the-turn-keeps/issues/new)

## Try to break Theorem 1

Work in the same laboratory axes for both beams. Let $e=(1,0)^T$, $t=(x,y)^T$ and $r=t-e$. The normalized sheet is $B=Z\sigma_s/2$ and $(I+B)t=e$. Passivity is the matrix condition $H=(B+B^\dagger)/2 \succeq 0$. Testing absorption on a single input cannot establish it.

1. Does the proof require zero loss for every input? It uses zero loss for the tested input and passivity for all inputs. This gives $Ht=0$.
2. Does the argument work at equality? From $T+R=1$ and continuity, $\operatorname{Re}x=T$. Thus $p=|x|^2/T\ge T$. For $T\ge 1/2$, the bound $D^2\le4p(1-p)\le4T(1-T)$ forces $p=T$ under the ideal contrast equality, including at the boundary.
3. Can an imaginary off-diagonal entry change the conclusion? Equality forces $x=T$ and $y=D/2$ real. Use $Ht=0$ before taking the real part of $Bt=e-t$. The remaining real skew coefficient is $D/(2T)$.
4. What if the data are noisy? The bound on page 3 controls a power fraction under exact zero loss. A robust bound on the hidden tensor would require more work. Please give tolerances and a conditioning analysis for any proposed inversion.

## The fraction example

Set $s=+1$ or $-1$. Compare two loads of the following form.

$$
B=\begin{pmatrix}iu&k\\-k&0\end{pmatrix},
\qquad
(k,u)=(5s/4,0)\quad\text{or}\quad(4s/5,123/100).
$$

Both are anti-Hermitian. Changing $s$ transposes each matrix. The second row fixes $y=kx$ and the first gives $x=1/(1+k^2+iu)$. Accordingly

$$
T=\frac{1+k^2}{(1+k^2)^2+u^2},\qquad
D=\frac{2k}{1+k^2},\qquad p=\frac{1}{1+k^2}.
$$

Substitute either pair to get $T=16/41$, $R=25/41$ and $D=40s/41$. The ratio $p$ changes from $16/41$ to $25/41$. [The exact check](checks/exact.py) computes the fields and analyzer intensities using rational arithmetic. This one witness illustrates the general construction on page 3.

## Check the remaining claims

| Pages | Question | Evidence |
|---|---|---|
| 2–3 | Are the jump condition, sign of the skew matrix and transpose convention consistent? | [Exact controls](checks/exact.py), [tensor solves](checks/wall.py) |
| 4 | Can a single linear probe miss gain in a circular mode? | [Passivity tests](checks/probe_disk_verify.py) |
| 5 | Which angle information disappears when three analyzer readings are sorted? | [Angle sweep](checks/wall.py) |
| 6 | Does the complex inverse recover both signs in common lab axes? What happens as crossed power vanishes? | [Two-beam checks](checks/sheet_verify.py) |
| 7 | Do both integrals stay unchanged when the scale moves at fixed exponent? | [Nine sweeps](checks/wall.py) |
| 8 | How sensitive is the aluminium comparison to the energy model? Can a proposed experiment resolve the optical difference? | [Energy inputs](checks/atom.py), [prior measurements](SOURCES.md) |

Literature leads are welcome, especially earlier results with the same observables and the same class of anisotropic sheets. The vacuum Hall calibration already appears in earlier work.

## Reproducible review report

Copy the block into an issue. A calculation by hand is welcome. Give the full SHA from the commit page or run `git rev-parse HEAD` in a clone.

```text
Commit reviewed
Page, equation or script
Reviewer and any role in building this work
Claim tested and assumptions
Calculation or exact command, directory and versions
Expected result
Observed result and residual or counterexample
What remains untested
```
