# What the Turn Keeps

**A sharp half-power test for the Hall response of a thin sheet**  
Jeromie Beasley · Working manuscript 1.0 · 15 December 2026 · Open for review

[Read the nine-page paper](paper/What-the-Turn-Keeps.pdf) · [Check the proof](REVIEW.md) · [Replay the calculations](REPRODUCE.md) · [Sources](SOURCES.md)

A beam hits a sheet. Half comes back and half goes through. Did the sheet turn the light clockwise, turn it the other way, or leave it alone?

**All three can give the same power readings.** A pair of labeled polarization filters separates them. Swap the labels and the sign flips.

| Ideal sheet | Transmitted | Reflected | Turn | Signed contrast |
|---|---:|---:|---:|---:|
| Reactive, no Hall response | 50% | 50% | 0° | 0 |
| Positive Hall response | 50% | 50% | +45° | +1 |
| Negative Hall response | 50% | 50% | −45° | −1 |

These are lossless model calculations. A sheet absorbing half the incident power can instead transmit 25% and reflect 25%.

![The ideal transmitted and reflected powers cross at unit Hall magnitude. Below half transmission, the alternative sheet has a different original-axis fraction.](paper/crossing.svg)

## What the paper asks reviewers to check

At a single frequency, illuminate a passive, local electric sheet at normal incidence in identical transparent media. Let $T$ and $R$ be the transmitted and reflected fractions of incident power. Let $D$ be the difference between the +45° and −45° transmitted powers, divided by $T$.

**Theorem 1, page 3.** Suppose this input loses no power and $D^2=4TR$.

- At or above **50% transmission**, the real antisymmetric part of the normalized conductivity is fixed by $D/(2T)$, even if the sheet responds differently along different axes.
- Below **50% transmission**, two different sheets can give the same $T,R,D$ for both field directions. Measure the fraction $p$ of transmitted power that keeps the incident polarization to distinguish the constructed pair.

The theorem identifies one coefficient under exact assumptions. The full conductivity tensor and the effect of measurement noise remain separate questions.

## Check one example in seconds

From the repository root, run this with Python 3. No packages or network access are needed.

```sh
python checks/exact.py
```

| Normalized Hall component | T | R | D | Original-axis fraction p |
|---|---:|---:|---:|---:|
| 5/4 | 16/41 | 25/41 | 40/41 | **16/41** |
| 4/5 with added reactance | 16/41 | 25/41 | 40/41 | **25/41** |

Reversing the field reverses both signs of the Hall component and the sign of the contrast. The two fractions in the last column remain distinct. [Exact output](results/exact.txt) · [Derivation](REVIEW.md#the-fraction-example)

## Where 137 enters

In the ideal vacuum model the normalized Hall magnitude is the number of conductance units times the fine-structure constant. Using the measured inverse coupling of 137.035999177, the model predicts 50.0131% transmission at 137 units and 49.6495% at 138 units. The continuous crossing falls between them.

The measured coupling is an input. This work does **not** derive its value, report an experiment at those plateaus, or claim that a suitable material has been found. Page 8 keeps the aluminium near miss and the experimental resolution limits in the record.

## Review and reuse

[Open a review issue](https://github.com/dicipler-pixel/what-the-turn-keeps/issues/new) with the commit, page or equation, assumptions and a calculation that someone else can repeat. [Review questions and a reporting template](REVIEW.md) include sign conventions, the inverse problem and prior art.

This is a research draft with a hand proof and numerical checks. Author review and independent review are pending. OpenAI assistants helped develop the extensions, write the draft and test the code. Those checks came from the same provider. No formal verification or priority claim is made.

[Editable manuscript](paper/Turn.typ) · [Numerical output](results/replay.txt) · [Citation](CITATION.cff) · [File checksums](SHA256SUMS)

© 2026 Jeromie Beasley. [MIT](LICENSES/MIT.txt) for the code and [CC BY 4.0](LICENSES/CC-BY-4.0.txt) for the original paper, figures and documentation. See [LICENSE](LICENSE) for scope and third-party exclusions.
