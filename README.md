# EdO-LCEC

EdO-LCEC is an environment-driven, online, target-free LiDAR-camera extrinsic calibration framework. Dual-path correspondence matching and multi-view multi-scene joint optimization are proposed to enhance robustness of extrinsic calibration.

📌: *Environment-Driven Online LiDAR-Camera Extrinsic Calibration*, available at [arXiv](https://arxiv.org/abs/2502.00801).


⭐: EdO-LCEC supports **3D sensor data browsing**, **target-free LiDAR-camera extrinsic calibration** and **manual, offline calibration**. To begin calibration, simply load your point cloud and image source files into the GUI and click a button. After calibration, you can view the rendered RGB point cloud using the calibrated extrinsic parameters to verify the results.


## 1. Publication:
This [paper](https://arxiv.org/pdf/2502.00801) was accepted to IEEE Transactions on Automation Science and Engineering (T-ASE). In this repository, we publish our toolbox software and its applicational tutorial. Please cite our paper if you find this repository useful. Thank you!

```
@ARTICLE{huang2025edo,
  title={Environment-Driven Online LiDAR-Camera Extrinsic Calibration}, 
  author={Huang, Zhiwei and Li, Jiaqi and Zhao, Hongbo and Ma, Xiao and Zhong, Ping and Zhou, Xiao-Hu and Ye, Wei and Fan, Rui},
  journal={IEEE Transactions on Automation Science and Engineering}, 
  year={2025}
}
```


## 2. Installation
To install EdO-LCEC, please refer to the [Installation Introduction](./doc/installation.md).


## 3. Getting Started
Please refer to the [User Guide](./doc/program.md) for application details of EdO-LCEC. Hope you enjoy!

## 4. Model Weights
We use the weights of MobileSAM and Depth Anything V2 for segmentation and depth estimation. Here we provide the links of the weights that we use: [GoogleDriveLink](https://drive.google.com/drive/folders/13ifIKfitXVmzdm2tWYvnVIOfu_JTWwsL?usp=sharing)  |  [BaiduDiskNetLink](https://pan.baidu.com/s/1GkxSfGwPNdM_kH2lGZ8eLQ?pwd=hef5). The users can also download other pre-trained weights from their official repositories.

After downloading the weights, please put them into [this folder](./bin/weights) (at the path ./bin/weights of this project). During calibration, the software will load the two weights from this path.

## Acknowledgement

We thank the authors of [MobileSAM](https://github.com/ChaoningZhang/MobileSAM) and [Depth Anything V2](https://github.com/DepthAnything/Depth-Anything-V2), as part of our algorithm is based on their repository. We also thank the authors of [Iridescence](https://github.com/koide3/iridescence), the gui surface of the toolbox is developed based on this repository.

<details>
<summary>
<a href="https://github.com/ChaoningZhang/MobileSAM">MobileSAM</a> (Faster Segment Anything) [<b>bib</b>]
</summary>

```bibtex
@article{mobile_sam,
  title={Faster Segment Anything: Towards Lightweight SAM for Mobile Applications},
  author={Zhang, Chaoning and Han, Dongshen and Qiao, Yu and Kim, Jung Uk and Bae, Sung-Ho and Lee, Seungkyu and Hong, Choong Seon},
  journal={arXiv preprint arXiv:2306.14289},
  year={2023}
}
```
</details>

<details>
<summary>
<a href="https://github.com/DepthAnything/Depth-Anything-V2">Depth Anything V2</a> [<b>bib</b>]
</summary>

```bibtex
@article{depth_anything_v2,
  title={Depth Anything V2},
  author={Yang, Lihe and Kang, Bingyi and Huang, Zilong and Zhao, Zhen and Xu, Xiaogang and Feng, Jiashi and Zhao, Hengshuang},
  journal={arXiv:2406.09414},
  year={2024}
}

@inproceedings{depth_anything_v1,
  title={Depth Anything: Unleashing the Power of Large-Scale Unlabeled Data}, 
  author={Yang, Lihe and Kang, Bingyi and Huang, Zilong and Xu, Xiaogang and Feng, Jiashi and Zhao, Hengshuang},
  booktitle={CVPR},
  year={2024}
}

```
</details>


