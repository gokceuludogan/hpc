# CMPE HPC

These repository contains example container images and slurm scripts. First time users, please check the Quickstart section. This does not aim to be comprensive but makes you submit your first job. Then you need to customize your environment and your computing tasks.

## Access

To access the HPC server on the CMPE network, you must be either on the university (eduroam) network or the CMPE network. Then, you can use the following `ssh` command to access the server:

```
ssh <your_boun_username>@79.123.177.160
```
Access to the server is granted if your machine's SSH key matches the one stored on the server.

For remote access, please follow the documents for the University's [VPN service](https://bilgiislem.bogazici.edu.tr/tr/ogrenciler-icin-vpn-hizmeti). After successfully establishing a connection to the VPN, you will be able to access the server using the `ssh` command above. 

## Quickstart 

Once you connect to the server, you can start using the Slurm resource manager to submit and manage jobs on the cluster. Slurm provides several commands that you will find useful in the job submission and monitoring process. When working with Slurm, you will frequently utilize various commands, including `sbatch`, `srun`, `squeue`, and `sinfo`, as part of your regular tasks. 

### Prepare an example Slurm script

Create a new file and paste the following content into it. Save the file as `cuda-python3-pandas-check.sh`:

```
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

- `#SBATCH --gpus=1`: Requests one GPU for the job.

- `#SBATCH --cpus-per-gpu=8`: Specifies that each GPU should have access to 8 CPU cores.

- `#SBATCH --mem-per-gpu=40G`: Allocates 40 GB of RAM per GPU.

- `source /opt/python3/venv/base/bin/activate`: Activates the Python virtual environment located at /opt/python3/venv/base. The virtual environment is setup when building the container.

- `python3 -c 'import pandas; print("Pandas Version:", pandas.__version__)'`: Runs a Python command within the job. It imports the pandas library and prints its version. You would replace this with your actual job.

### Submit your task

From your termina, navigate to the directory where you saved the `cuda-python3-pandas-check.sh` script. Submit the job to the Slurm scheduler using the sbatch command:

```
sbatch --wait cuda-python3-pandas-check.sh
```

When you submit a job to the Slurm scheduler, it will process the request and execute the job within the specified containerized environment. The job's output will be written to a file named slurm-<job-id>.out, where you can check the results and any printed output. By default, Slurm works asynchronously, meaning that it immediately returns control to the user after job submission.

However, if you want to block and wait for the job to complete before the Slurm command returns, you can add the --wait directive. This will cause the Slurm command to remain active until the job has finished running. Normally, you would want to not use it but it is helpful when using Slurm for the first time.

## Build your own environment and container 

To be continued...
