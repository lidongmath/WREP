# WREP (IDL)

An author-provided IDL implementation of the wavelet-based red edge position (WREP) method described in:

> Li, D., Cheng, T., Zhou, K., Zheng, H., Yao, X., Tian, Y., Zhu, Y., & Cao, W. (2017). WREP: A wavelet-based technique for extracting the red edge position from reflectance spectra for estimating leaf and canopy chlorophyll contents of cereal crops. *ISPRS Journal of Photogrammetry and Remote Sensing, 129*, 103–117. https://doi.org/10.1016/j.isprsjprs.2017.04.024

WREP extracts the red edge position from the zero crossing of a continuous-wavelet-transformed reflectance spectrum in the 680–760 nm region.

## Files

- `WREP.pro`: IDL implementation.
- `sample_spectra.csv`: example reflectance spectra.
- `WREP.csv`: expected output for the example data.
- `Explanation.txt`: brief notes about the data format and wavelet scale.

## Requirements

IDL with the `READ_CSV`, `WRITE_CSV`, and `WV_CWT` routines. No ENVI-specific routine is required.

## Usage

Edit the input path in `WREP.pro`. When running IDL from the repository directory, use:

```idl
fn = 'sample_spectra.csv'
```

Compile and run:

```text
IDL> .compile WREP.pro
IDL> WREP
```

The program writes `WREP.csv` next to the input file. Each row contains the WREP value, in nm, for the corresponding spectrum column.

## Input format

- First row: biochemical parameter or sample label for each spectrum.
- First column: wavelength in nm.
- Remaining cells: reflectance values, with one spectrum per column.

The current code assumes wavelengths start at 400 nm, use a 1 nm interval, and include 680–760 nm. The default wavelet scale is `sc = 4`.

## Contact

Dong Li ([dongmath.li@tum.de](mailto:dongmath.li@tum.de))
Tao Cheng ([tcheng@njau.edu.cn](mailto:tcheng@njau.edu.cn))
