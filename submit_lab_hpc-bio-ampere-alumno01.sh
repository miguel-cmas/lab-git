#!/bin/bash
#SBATCH --job-name=file-cut
#SBATCH --partition=hpc-bio-ampere
#SBATCH --ntasks=4
#SBATCH --chdir=/home/alumno01/lab3

for i in {1..4}; do
    srun --exclusive -n1 ./file-cut.sh Sample$i.fastq &
done
wait
