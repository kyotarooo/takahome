#!/bin/zsh
#PBS -N bulk
#PBS -l nodes=amdmi02:ppn=32
#PBS -e stderr_cutoff.txt
#PBS -o stdout_cutoff.txt

cd $PBS_O_WORKDIR

source /home/common/intel/oneapi/setvars.sh > /dev/null 2>&1
# QE実行ファイルの場所 (ここが重要！ご提示のパスを採用)
QE_BIN=~/q-e/bin/pw.x
# スレッド並列数の指定
export OMP_NUM_THREADS=32

mpirun -np 1 ${QE_BIN} -in bulk.in > sic_bulk_ref.out
