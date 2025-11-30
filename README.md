# CMPE HPC

This repository contains example container images and Slurm scripts. First-time users, please check [the Quickstart section](#quickstart). This does not aim to be comprehensive but allows you to submit your first job. Then, you need to customize your environment and your computing tasks.

## Access

To access the HPC server on the CMPE network, you must be either on the university (eduroam) network or the CMPE network. Then, you can use the following `ssh` command to access the server:

```bash
ssh <your_boun_username>@79.123.177.160
```

Access to the server is granted if one of your machine's SSH keys matches the one stored on the server.
After adding your local SSH key in [GitHub settings](https://github.com/settings/keys), you should wait till the next day for the syncing between GitHub and the server to take place.
After midnight, you can access the server. 
Note: Generate an SSH key, if you don't have any, by the command `ssh-keygen` in your terminal and store it in your GitHub account.

For remote access, please follow the documentation of the university's [VPN service](https://bilgiislem.bogazici.edu.tr/tr/ogrenciler-icin-vpn-hizmeti). After successfully establishing a connection to the VPN, you will be able to access the server using the `ssh` command above. 

## Quickstart 

Once you are connected to the server, you can start using the Slurm resource manager to submit and manage jobs on the cluster. Slurm provides several commands that you will find useful for job submission and monitoring processes. When working with Slurm, you will frequently utilize various commands, including `sbatch`, `srun`, `squeue`, and `sinfo`, as part of your regular tasks. 

### Prepare an example Slurm script

Create a new file and paste the following content into it. Save the file as `cuda-python3-pandas-check.sh`:

```bash
#!/bin/bash
#SBATCH --container-image ghcr.io\#bouncmpe/cuda-python3
#SBATCH --gpus=1
#SBATCH --cpus-per-gpu=8
#SBATCH --mem-per-gpu=40G

source /opt/python3/venv/base/bin/activate
python3 -c 'import pandas; print("Pandas Version:", pandas.__version__)'
```

Let's briefly understand the directives used in the Slurm script:

- `#SBATCH --container-image ghcr.io\#bouncmpe/cuda-python3`: Specifies the container image to be used for the job. This image includes CUDA support and Python 3.

- `#SBATCH --gpus=1`: Requests one GPU for the job. Note: If your job does not require a GPU, you are advised not to include this command and, thus, not to allocate any GPUs to your Slurm job unnecessarily.

- `#SBATCH --cpus-per-gpu=8`: Specifies that each GPU should access 8 CPU cores.

- `#SBATCH --mem-per-gpu=40G`: Allocates 40 GB of RAM per GPU.

- `source /opt/python3/venv/base/bin/activate`: Activates the Python virtual environment located at /opt/python3/venv/base. The virtual environment is set up when building the container.

- `python3 -c 'import pandas; print("Pandas Version:", pandas.__version__)'`: Runs a Python command within the job. It imports the 'pandas' library and prints its version. You would replace this with your actual job.

### Submit your task

From your terminal, navigate to the directory where you saved the `cuda-python3-pandas-check.sh` script. Submit the job to the Slurm scheduler using the `sbatch` command:

```bash
sbatch --wait cuda-python3-pandas-check.sh
```

When you submit a job to the Slurm scheduler, it will process the request and execute the job within the specified containerized environment. The job's output will be written to a file named `Slurm-<job-id>.out`, where you can check the results and any printed output. By default, Slurm works asynchronously, meaning that it immediately returns control to the user after job submission.

However, if you want to block and wait for the job to complete before the Slurm command returns, you can add the `--wait` directive. This will cause the Slurm command to remain active until the job has finished running. Normally, you would not want to use 'wait', but it is helpful when using Slurm for the first time.

## Build your own environment and container 

You can use the example in this repository to build your own customized container file and workflow using GitHub Actions ([image](./containers/cuda-python3/Dockerfile),[workflow](.github/workflows/cuda-python3-cbuild.yml)). This workflow uses GitHub Container Registry (`ghcr.io`), and it would be more convenient if you have a large image and low upload speeds when pushing your image to a registry. Please follow the [Dockerfile format](https://docs.docker.com/reference/dockerfile/) and [GHA documentation](https://docs.github.com/en/actions) when writing your contaier images.

You can use [this link](https://docs.github.com/en/packages/working-with-a-github-packages-registry/working-with-the-container-registry) to have your own containers in the GitHub Container registry.

If you do not need a fully custom container, please use the most complete container image for your work rather than downloading large packages in the script. If you are to use PyTorch, Nvidia (and others) has version-controlled container images. 

- PyTorch: https://catalog.ngc.nvidia.com/orgs/nvidia/containers/pytorch
- TensorFlow: https://catalog.ngc.nvidia.com/orgs/nvidia/containers/tensorflow
- And many others...

## Policies

We have a few policies in place regarding the server:

- We update your access keys periodically via the GitHub server. Therefore, if you change or add a new key on your GitHub account, this will be updated shortly on the server. The current syncronization period is 3 hours. 
- We use Slurm's fairshare algorithm for job priorities based on your past usage. Your priority will reduce as you use more time on the server. These stats will be reset quarterly.
- Always remember that our resources are limited and this is a shared system where there are other users besides you. We will not impose any hard cap on your usage and trust your well intentions. Let's continue this way.
