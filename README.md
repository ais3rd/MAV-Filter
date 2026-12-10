# MAV-Filter

A Delphi VCL app for biomedical signal processing: it generates a rectangular (square) wave with optional Gaussian white noise, applies a forward/backward moving-average (MAV) filter, designs FIR low/high/band-pass/band-stop filters from their ideal impulse responses, and shows the DFT and frequency response with TeeChart.

![MAV-Filter - Signal Char. tab](tab1-signal.png)

## Tabs

### Signal Char.
- Inputs: **Sample Rate** `fs`, **Sample Count** `N`, **Amp** `A`, **Freq** `f`, and **Gaussian WN** (**Std. Dev.** `σ`, **On**).
- **Plot** builds the signal; **DFT** plots its magnitude spectrum.

The signal is a square wave built from its Fourier series (odd harmonics only), plus optional Gaussian white noise:
```
x(t) = (4A/π) · Σ  sin(2π·k·f·t) / k      k = 1, 3, 5, ... ≤ M
M = min( Trunc(fs / (2f)), 15 )
```
Gaussian white noise via Box–Muller (added when **On** is checked):
```
w = σ · √(−2·ln u1) · cos(2π·u2),   u1 = 1 − Random, u2 = Random
```

### MAV
![MAV tab](tab2-mav.png)

- **Filter Order** `M`, **Forward** / **Backward**, then **y[n]**, **DFT**, **Freq. Resp.**

Forward and backward moving average:
```
y1[n] = (1/M) · Σ_{j=0}^{M-1} x[n−j]
y2[n] = (1/M) · Σ_{j=0}^{M-1} y1[n+j]
```
Magnitude response:
```
H(f) = sin(π·f·M/fs) / (M·sin(π·f/fs)),   H(0) = 1
```

### Filter
![Filter tab](tab3-filter.png)

- **Filter Type**: LPF, HPF, BPF, BSF; **fc 1**, **fc 2**, **Tap Filter** `M`.
- **y[n]** builds `h[n]`, `b_i` and the filtered signal; **DFT** plots the filtered spectrum; **Freq. Resp.** plots `|H(f)|`.

Normalized cutoffs:
```
Ωc = 2π·fc1/fs,   ΩL = 2π·fc1/fs,   ΩH = 2π·fc2/fs
```
Ideal coefficients for `−M ≤ i ≤ M`:
| Type | `h(0)` | `h(i)`, `i ≠ 0` |
|---|---|---|
| Lowpass | `Ωc/π` | `sin(Ωc·i)/(iπ)` |
| Highpass | `(π−Ωc)/π` | `−sin(Ωc·i)/(iπ)` |
| Bandpass | `(ΩH−ΩL)/π` | `(sin(ΩH·i) − sin(ΩL·i))/(iπ)` |
| Bandstop | `(π−ΩH+ΩL)/π` | `−(sin(ΩH·i) − sin(ΩL·i))/(iπ)` |

Causal shift, output, and frequency response:
```
b_i = h(i − M),   i = 0 … 2M
y[n] = Σ_{i=0}^{2M} b_i · x[n−i]
H(e^{jΩ}) = Σ_{i=0}^{2M} b_i · e^(−j·Ω·i)
```
The `h[n]` chart plots the coefficients at `x = i − M` (i.e. `−M … M`).

## DFT
The DFT is computed from scratch for `k = 0 … N/2`:
```
X[k] = Σ x[n] · e^(−j·2π·k·n / N)

Re{X[k]} =  Σ x[n] · cos(2π·k·n / N)
Im{X[k]} = −Σ x[n] · sin(2π·k·n / N)
|X[k]|   = √(Re² + Im²) / N        (k = 0, DC and k = N/2, Nyquist)
|X[k]|   = √(Re² + Im²) / (N/2)    (otherwise)
```
Each bin is converted to Hz:
```
f = k · fs / N
```

## Defaults
| Field | Default |
|---|---|
| Sample Rate `fs` | 200 Hz |
| Sample Count `N` | 200 |
| Amp `A` | 10 |
| Freq `f` | 2 Hz |
| Gaussian WN `σ` | 1 (On) |
| MAV Filter Order `M` | 5 |
| fc 1 | 20 Hz |
| fc 2 | 50 Hz |
| Tap Filter `M` | 6 |

## Usage
1. On **Signal Char.** set the parameters and click **Plot**; click **DFT** for the original spectrum.
2. On **MAV** choose Forward/Backward, set the order, click **y[n]**, then **DFT** and **Freq. Resp.**
3. On **Filter** pick the type and cutoffs, click **y[n]**, then **DFT** and **Freq. Resp.**

The app assumes valid numeric inputs and does not validate them.

## Build
Open `Project1.dproj` in Delphi (RAD Studio, Community Edition works) and run it. It needs the VCL and TeeChart.

## License
Released under the [MIT License](LICENSE).
