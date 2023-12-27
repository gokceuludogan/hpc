#!/bin/bash
#SBATCH --container-image nvcr.io\#nvidia/pytorch:23.12-py3
#SBATCH --gpus=1
#SBATCH --cpus-per-gpu=8
#SBATCH --mem-per-gpu=40G

python -c 'import torch; print(torch.__version__); print(torch.cuda.is_available())'
