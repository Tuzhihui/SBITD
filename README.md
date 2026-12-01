# SBITD

MATLAB implementation of **Slice-wise Bimodal Irregular Tensor Decomposition and Completion**.

## Requirements

- MATLAB R2022a or later
- Image Processing Toolbox
- Statistics and Machine Learning Toolbox

## Usage

Run the following in MATLAB from the repository folder:

```matlab
demo_PLISM_MY
```

The default sampling rate is `SR = 0.1`. To reproduce the other settings, change `SR` in `demo_PLISM_MY.m` to `0.01` or `0.05`.

## Expected results

| Sampling rate | MPSNR (dB) | RelErr |
| --- | ---: | ---: |
| 0.01 | 17.07 | 0.1835 |
| 0.05 | 21.00 | 0.1202 |
| 0.10 | 21.76 | 0.1106 |

## Data

`PLISM_MY.mat` is a processed subset (cropped patches, RGB channels split into slices) of the [PLISM dataset](https://doi.org/10.25452/figshare.plus.24988074) by Ochi et al., distributed under the [CC BY 4.0 license](https://creativecommons.org/licenses/by/4.0/). If you use these data, please cite:

> M. Ochi et al. Registered multi-device/staining histology image dataset for domain-agnostic machine learning models. *Scientific Data*, 11, 330 (2024). https://doi.org/10.1038/s41597-024-03122-5

## Citation

> Zhihui Tu, Susu Lv, Jingjing Xu, Qian Xu, Wenyu Hu, and Jian Lu. Slice-wise Bimodal Irregular Tensor Decomposition and Completion.

## License

The code is released under the MIT License. The PLISM data are subject to their own license above.

Contact: Zhihui Tu (tuzh_2019@163.com)
