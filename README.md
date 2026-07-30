*Verilog-based* real-time audio spectrum visualizer using the **Goertzel algorithm** — detects 8 frequency bands from raw audio samples, smooths them with peak-hold/decay, and scales them logarithmically into bar heights, fully verified through simulation.
## Goertzel Algorithm
Highly efficient algorithm used in DSP to detect if one specific target frequency is present or not. It is an IIR (Infinite Impulse Response) filter.
### Step 1: Calculate the Single Tuning Multiplier (C)
Calculate a single tuning multiplier, $C$, which bakes your target frequency into the math. You only calculate this once.

$$C = 2 \cos\left(2\pi \frac{f_{\text{target}}}{f_{\text{sample}}}\right)$$

* $f_{\text{target}}$: The frequency you want to find (e.g., 440 Hz).
* $f_{\text{sample}}$: How many times per second the ADC takes a snapshot (e.g., 8000 Hz).
### Step 2: Storing Accumulating Energy Through Feedback Loop
Create two variables to remember the past two states: `Q1` and `Q2`, both starting at `0`.
Loop through your array of 16-bit audio integers (usually chunks of around 200 integers at a time). For every integer `x[n]`:

$$Q_0 = x[n] + (C \cdot Q_1) - Q_2$$

Then, shift the memory for the next loop:
* `Q2` becomes `Q1`
* `Q1` becomes `Q0`

### Step 3: Calculating Final Power
Take the final numbers left in `Q1` and `Q2` and calculate the total accumulated power:

$$\text{Power} = Q_1^2 + Q_2^2 - (C \cdot Q_1 \cdot Q_2)$$


### Final Logic Summary
1. **If the power is astronomically large:** Target frequency exists
2. **If the power is tiny:** Target frequency does not exist

## Code Base
### goertzel.v
Implements a **single-band Goertzel filter**. 

This module accepts one **signed 16-bit audio sample** per clock cycle (gated by `sample_valid`) and accumulates it into two 32-bit feedback registers, `s1` and `s2`, using the recurrence relation:
`s1_next = sample_in + (COEFF × s1) − s2`

Samples are collected in blocks of `N` (set via parameter); once `count` reaches `N`, the module computes a final signed 64-bit magnitude value, `power = s1² + s2² − COEFF·s1·s2`, asserts `power_valid` for one clock cycle, and resets its internal state to begin accumulating the next block.

### spectrum.v
Instantiates eight parallel `goertzel` band detectors, each wired to the same incoming audio sample stream (`sample_in`, `sample_valid`), forming a complete 8-band real-time spectrum analyzer.

Each band is tuned to a distinct target frequency via its `COEFF` parameter — a Q2.14 fixed-point constant computed as `2 × cos(2π × k / N)`, where `k = round(N × target_frequency / sample_rate)`. With `N = 480` and an assumed 48 kHz sample rate, each band resolves frequencies to within 100 Hz, and produces a new spectrum reading every 10 ms (480 samples).

| Band  | Target Frequency | k   | COEFF (Q2.14) | N   |
| ----- | ---------------- | --- | ------------- | --- |
| band0 | 100 Hz           | 1   | 32763         | 480 |
| band1 | 200 Hz           | 2   | 32758         | 480 |
| band2 | 400 Hz           | 4   | 32725         | 480 |
| band3 | 800 Hz           | 8   | 32590         | 480 |
| band4 | 1600 Hz          | 16  | 32051         | 480 |
| band5 | 3200 Hz          | 32  | 29937         | 480 |
| band6 | 6400 Hz          | 64  | 21926         | 480 |
| band7 | 12800 Hz         | 128 | -3426         | 480 |

**Outputs:** `power0`–`power7` (signed 64-bit magnitude readings, one per band) and a single shared `power_valid` pulse, asserted for one clock cycle whenever a fresh set of 8 band readings is ready.

### peak_hold.v
Implements a peak-hold-with-decay smoothing stage, converting the raw, block-by-block `power` readings from a `goertzel` band into a visually stable "bar height" signal suitable for driving a display.

`abs_power` — this corrects for occasional small negative readings caused by fixed-point rounding noise in the Goertzel calculation

The `DECAY` parameter controls how quickly bars fall after a peak

### bar_scaler.v
Converts a large, widely-varying `peak` magnitude into a small, fixed-range bar height suitable for a pixel display — using a logarithmic scale.

it scans all 64 bits of `peak_in` via the combinational `always @(*)` block and records the position of the **highest bit that is set to `1`**`highest_bit`
Because `peak_in` is 64 bits wide, `highest_bit` naturally falls within `0`–`63` — conveniently matching the desired output range directly, with no separate clamping step needed. The result is latched into `bar_out` on the next clock edge whenever `update` pulses, and reset to `0` on `rst`.

### visualiser_core.v
The top-level integration module, wiring together `spectrum.v`, eight instances of `peak_hold.v`, and eight instances of `bar_scaler.v` into one complete, self-contained audio visualizer pipeline. It accepts a single raw audio sample stream as input and produces eight final, display-ready bar heights as output — with no manual intervention or value hand-off required between stages.

## Limitations
Real audio signals rarely align perfectly with the block boundary (`N = 480` samples), causing a small amount of energy to **"leak" into neighboring frequency bins**. This effect is most **pronounced in the lowest-frequency band**, since a 100 Hz wave completes relatively few cycles within a single 480-sample (~10 ms) block, making it especially sensitive to any misalignment. As a result, **`band0` has been observed to read elevated values even when no significant 100 Hz content is present in the input signal.**
