# MATLAB Signals, Fourier Analysis & Control Systems

A collection of 24 MATLAB scripts from five undergraduate coursework assignments in **Signals and Systems** and **Control Systems**. The examples cover signal transformation, convolution, spectral analysis, Laplace-domain representations, dynamic systems, and an interactive control-system visualization.

The scripts were recovered from archived assignment reports and organized into standalone examples. They use synthetic signals and fixed numerical parameters; no external datasets are required.

## Repository structure

| Folder | Scripts | Topics |
|---|---:|---|
| [01-signals-and-convolution](01-signals-and-convolution) | 2 | Continuous- and discrete-time signals, scaling, shifting, commutative convolution and energy |
| [02-fourier-series](02-fourier-series) | 7 | Complex exponential Fourier series, magnitude/phase spectra, time shifts, DC removal, differentiation and partial-sum synthesis |
| [03-fourier-transform](03-fourier-transform) | 8 | Numerical CTFT using centered FFT, shift/reversal, modulation, scaling/product, convolution, sinc and ideal low-pass filtering |
| [04-laplace-transform](04-laplace-transform) | 2 | Symbolic Laplace transforms, pole-zero maps, region of convergence (ROC), inverse Laplace and stability |
| [05-control-systems](05-control-systems) | 5 | Root locus, damping ratio, additional poles/zeros, mass–spring–damper state-space response and interactive step/Bode plots |
| [validation](validation) | — | Independent numerical checks, representative output plots and reproducibility script |

## Representative results

The following figure was regenerated using NumPy, SciPy and Matplotlib as an independent cross-check of the underlying examples. It is not a screenshot of MATLAB execution.

![Representative numerical results](validation/representative_results.svg)

| Example | Independent result |
|---|---:|
| Continuous convolution: maximum difference between reversed operand order | 5.33 × 10⁻¹⁵ |
| Discrete convolution: energy | 2291 |
| Fourier series: reconstruction RMSE (8 → 50 harmonics) | 0.1123 → 0.0456 |
| Centered FFT: maximum full-spectrum round-trip error | 7.11 × 10⁻¹⁵ |
| Laplace example: rightmost pole real part | −8 |
| Second-order system at ζ = 0.6: step overshoot | 9.48% |
| Mass–spring system: initial displacement | 0.1 m |

All 15 independent checks passed; the full numerical output is in [summary.csv](validation/summary.csv).

## Prerequisites

- MATLAB (R2019b or later recommended for the plotting and interactive UI functions).
- **Symbolic Math Toolbox** for `04-laplace-transform/laplace_transform_properties.m`.
- **Control System Toolbox** for the scripts in `05-control-systems`.
- The signals, Fourier series, and Fourier transform scripts use base MATLAB functionality.

## How to run

1. Clone or download this repository.
2. Open the repository folder in MATLAB and set it as the Current Folder.
3. Open any `.m` file in the MATLAB Editor and press **Run**, or enter one of the following commands in the Command Window:

```matlab
run('01-signals-and-convolution/continuous_convolution.m')
run('02-fourier-series/rectangular_pulse_train.m')
run('03-fourier-transform/ideal_lowpass_filtering.m')
run('04-laplace-transform/transfer_function_roc.m')
run('05-control-systems/interactive_step_bode.m')
```

Each script is independent and produces its own figures (some also print values to the Command Window). The last example opens a slider-based UI for exploring the effect of the damping coefficient on the step and Bode magnitude responses. Run examples individually so figures from the preceding script are not overwritten. To save a standard figure, use MATLAB's figure export menu or `exportgraphics(gcf,'result.png')`.

### Reproduce the independent validation

Python is optional and is **not** required to run the MATLAB files. From the repository root:

```bash
python -m pip install -r validation/requirements.txt
python validation/check_numerics.py
```

This regenerates `validation/summary.csv` and `validation/representative_results.svg` and raises an assertion if a numerical check fails.

## Archive and validation notes

- This is a coursework archive, not a production software library. The original report PDFs and assignment handouts are intentionally not included.
- The archived scripts were reconstructed from their PDF text, with broken line wraps and truncated plot labels repaired. Fixed numerical parameters were retained while personal identifiers were removed.
- Numerical corrections include centered FFT bins/inversion and angular-frequency labels, handling the removable sinc singularity near zero, finite-difference scaling of the pulse-train derivative, physical displacement/velocity state definitions, and the low-pass filtering example's zero-padded linear convolution. Phase at negligible spectral magnitude is omitted because it is not meaningful.
- FFT-based continuous-time spectra are finite-window, sampled approximations; Fourier-series partial sums show Gibbs ringing near discontinuities.
- Static delimiter and block checks were performed, and representative equations were verified independently in Python. The actual MATLAB scripts and interactive UI have not been executed in MATLAB in this archive-preparation environment.
