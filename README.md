# The Dual

This plugin was called TheDarkOne until December 2026. Its files keep that name, so songs made with it still open.

A two-stage mastering compressor as a VST3 and standalone app: an optical stage, then a discrete VCA stage, into switchable
Nickel, Iron, Steel and Gold output transformer models. Stereo-linked or dual mono, with a sidechain high-pass and two gain-reduction
meters. Runs at 2x oversampling. It is also built into The Workshop.

An independent design, built from how this kind of dual optical / discrete compressor with interchangeable transformers behaves.
It is not a model of, and is not affiliated with or endorsed by, any maker of such hardware.

## Optical stage
Fixed 2:1 ratio with a wide soft knee, about 10 ms attack and a two-stage release: half the gain reduction comes back in about
60 ms, the rest slowly. The longer and harder it has been working, the slower that second stage (0.5 to 5 s), as the light-dependent
resistor in an optical compressor remembers. Controls: **Threshold** (-40 to 0 dB) and make-up **Gain** (0 to 20 dB).

## Discrete stage
A feed-forward VCA compressor / limiter after the optical stage: **Threshold**, **Ratio** (1.2:1, 2:1, 3:1, 4:1, 6:1, Flood at about
20:1), **Attack** (0.1, 0.5, 1, 5, 10, 30 ms), **Recover** (0.1, 0.25, 0.5, 0.8, 1.2 s, or Dual: the optical stage's two-stage release)
and make-up **Gain**. Each stage has its own **IN** switch, so there are three compressors in one.

## Transformers
* **Nickel**: the cleanest, natural lows and a touch of air (+0.8 dB shelf at 12 kHz).
* **Iron**: a Class-A output stage: even harmonics and a lift around 110 Hz (+1 dB).
* **Steel**: the most colour: low-frequency core saturation (odd harmonics, strongest in the lows) and a lift around 40 Hz (+1.3 dB).
* **Gold**: airy (+1.5 dB shelf from 6.5 kHz), a little warmth when pushed, and lows around 100 Hz that swell as the two stages
  compress (up to 1.6 dB) and go flat again when they let go. It is a switch of its own for the host ("Transformer Gold"), so the
  automation of songs made before it still lands on the right transformer.

0 dBFS is taken as +18 dBu. The colour grows with level: push **Input** (and pull **Output** back) for more. At -3 dBFS on 100 Hz the
third harmonic is about -50 dB on Nickel, -37 dB on Iron (plus -33 dB second) and -26 dB on Steel.

## Also
**Mode**: Stereo (one gain reduction for both sides, from the louder) or Dual mono. **Sidechain HPF** (off, 90, 150 Hz) keeps the bass
from pumping the mix. **Mix** for parallel compression, **Output** level, **Bypass**. 12 presets.

## Presets
The bar at the top of the window lists the factory presets and **Your presets**. **<** and **>** step through them. **Save** asks for
a name and stores all the current settings in `Documents / Umberfield Presets / The Dual` (a small `.ufxpreset` file, safe to copy to another
computer); **Delete** moves one of your presets to the trash, and **Open the presets folder** shows them. The same presets appear in
The Dual built into The Workshop.

## Build
Push to GitHub; the Actions workflow builds the VST3 and standalone app (Windows, macOS, Linux) with JUCE 8, runs the DSP test
(both stages' ratios, attack timing, the two-stage release, the transformers' EQ and harmonics, stereo link) and builds a Windows
installer. Manufacturer: Umberfield Audio (`uFx1`), plugin code `TDk1`.

    cmake -B build -DCMAKE_BUILD_TYPE=Release
    cmake --build build --config Release
    ctest --test-dir build -C Release

## Installing (Windows, Mac and Linux)

Every push builds all three on GitHub. Open the run under **Actions** and download from its artifacts:

- **TheDual-Windows** (from *Build*): run `TheDual-Setup.exe`. The VST3 goes to `C:\Program Files\Common Files\VST3\Umberfield Audio`, the app to
  `C:\Program Files\Umberfield Audio`, with a Desktop shortcut if you want one.
  A copy from before the Umberfield Audio folder is removed. The bare VST3 is in the download too.
- **TheDual-Mac** (from *Build Mac*): open `TheDarkOne-Mac.pkg`, for Intel and Apple Silicon, macOS 11 or later. It installs the VST3, the Audio
  Unit (Logic, GarageBand), and the app in *Applications / Umberfield Audio* with a Desktop shortcut if you want one. It is not signed with an Apple developer account, so the first time macOS
  blocks it: open *System Settings > Privacy & Security* and click *Open Anyway*.
- **TheDual-Linux** (from *Build*): unpack `TheDual-Linux.tar.gz` and run `./install.sh`. The VST3 goes to `~/.vst3/Umberfield Audio`, the app to
  the applications menu, with a Desktop shortcut if you want one.
  `./install.sh --uninstall` removes it. Built on Ubuntu 24.04 (needs glibc 2.39 or later).

## Bookends

The strip along the bottom puts the two amplifiers of Umberto's hand-built pedal around the whole plugin: a MOSFET booster with a
fixed 5k resistor in front and a Fetzer Valve JFET stage behind, with a volume knob ahead of the JFET. It is off by default and then a plain wire, so songs
saved before it sound the same. **Volume** at 0 dB is as loud as without Bookends; higher is louder and warmer. Switched on, the
two stages add about one sample of delay (0.02 ms), which is not reported to the host. Factory presets leave the strip as it is.
