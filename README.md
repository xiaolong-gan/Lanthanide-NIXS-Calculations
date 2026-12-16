# Lanthanide N4,5 NIXS Multiplet Benchmark Dataset

## Overview

[TO FILL: one paragraph summarizing the dataset and its purpose. State that this deposit accompanies the manuscript "Combining Core-Level Non-Resonant Inelastic X-ray Scattering with Crystal-Field Multiplet Calculations to Probe Rare-Earth 4f Electronic States".]

This dataset contains the Quanty input files, the calculated spectra, the Cowan radial wavefunctions, and gnuplot plotting scripts used to produce the non-resonant inelastic x-ray scattering (NIXS) results at the lanthanide N4,5 (4d -> 4f) edges, the Ce4+/Ce3+ and Eu2+/Eu3+ valence pairs, and the uranium O4,5 (5d -> 5f) benchmark. The raw multi-channel Quanty output has been reduced to the physical spectral intensity so that the deposit stays compact and version-control friendly.

## Directory structure

```
lanthanide_NIXS_benchmark/
├── calculations/
│   ├── radial_wavefunctions/   # 19 Cowan atomic Hartree-Fock radial wavefunctions (deduplicated)
│   ├── lanthanides/            # 13 trivalent-ion folders (Ce3+ plus 12 standard ions)
│   │   └── <Ln>3+/
│   │       ├── isotropic/      # q3, q6, q9 momentum transfers
│   │       └── crystal_field/  # NoCF, D4h, Td (Ce3+ additionally Oh, D3h)
│   ├── valence_pairs/          # Ce4+ and Eu2+ (Ce3+/Eu3+ reside under lanthanides/)
│   └── uranium_benchmark/      # U5f1, U5f2, U5f3
└── README.md
```

## Contents

- **calculations/radial_wavefunctions**: 19 atomic Hartree-Fock radial wavefunctions generated with the Cowan code. The identical copies that originally appeared inside every calculation folder have been consolidated here to avoid duplication.
- **calculations/lanthanides**: trivalent lanthanide ions. Each `isotropic/qN` folder holds the spectrum at momentum transfer |q| = N (atomic units); each `crystal_field/<symmetry>` folder holds the symmetry-resolved calculation, together with a ground-state probe and, where available, a per-initial-state comparison.
- **calculations/valence_pairs**: the non-trivalent members of the valence comparisons (Ce4+, Eu2+). The corresponding trivalent spectra are under lanthanides/.
- **calculations/uranium_benchmark**: uranium O4,5 calculations used to validate the multiplet engine.

## File formats

- `.Quanty`: self-contained Quanty input script (Hamiltonian, Slater integrals, spin-orbit constants, crystal-field parameters, broadening, and output options).
- `.dat`: plain-text spectral data in one of two forms.
  - *Reduced spectrum* (two columns): a short comment header followed by `Energy` and the physical `Intensity = -sum_k Im[k]`, i.e. the negative sum of the imaginary parts over all computed multipole channels. This is the compact form used for the full isotropic and symmetry-resolved spectra.
  - *Channel-resolved spectrum*: the energy followed by physically meaningful channel columns rather than raw Re/Im pairs, namely the dipole/octupole/hexadecapole decomposition (`I_T1`, `I_T3`, `I_T5`) or the per-initial-state intensities. The comment header documents the channel count and the crystal-field and broadening settings.
- `.gnuplot`: gnuplot script used to render the spectrum; it applies the same `-sum Im` intensity and any display energy offset.
- `.png`: rendered preview image.
- `.txt`: ground-state probe output and related diagnostic text.
- `Rnl*` (no extension): radial wavefunction files referenced by the Quanty scripts.

## Reproducing the calculations

1. **Software**: Quanty [TO FILL: version].
2. **Radial wavefunctions**: place the `radial_wavefunctions` folder at the referenced location, or edit the hard-coded `E:/Quanty/...` paths inside each `.Quanty` file to point to the local relative path.
3. **Run**: execute the `.Quanty` file with Quanty. This regenerates the full multi-channel output (Re/Im pairs for every channel); reduce it to the two-column physical intensity with `Intensity = -sum_k Im[k]`, matching the `.dat` files supplied here.
4. **Plotting**: run the accompanying `.gnuplot` script, or load the two-column `.dat` directly in any plotting software.

## Data conventions

- The physical intensity is the negative sum of the imaginary parts over all output channels, identical to the quantity plotted by the gnuplot scripts.
- The energy column is the relative energy loss in eV; any fixed offset used only for display is applied inside the plotting script, not in the data.
- Spectra used for cross-symmetry comparison are area-normalized.
- [TO FILL: confirm the broadening values (Gaussian and Lorentzian half-widths) and the Slater-integral reduction factor so they match the manuscript.]

## How to cite

[TO FILL: insert the Zenodo DOI generated for this deposit and add the corresponding data reference to the manuscript reference list.]

## License

This dataset is released under the Creative Commons Attribution 4.0 International License (CC-BY-4.0).

## Contact

[TO FILL: corresponding author name and institutional email address.]
