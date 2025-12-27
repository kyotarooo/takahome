#!/bin/zsh
#PBS -N BulkAll
#PBS -l nodes=intca02:ppn=32
#PBS -e stderr_bulk_all.txt
#PBS -o stdout_bulk_all.txt

cd $PBS_O_WORKDIR
source /home/common/intel/oneapi/setvars.sh > /dev/null 2>&1
QE_BIN=~/q-e/bin/pw.x
export OMP_NUM_THREADS=32

echo 'Running bulk_0.in...'
mpirun -np 1 $QE_BIN -in bulk_0.in > bulk_0.out
echo 'Done.'

echo 'Running bulk_1.in...'
mpirun -np 1 $QE_BIN -in bulk_1.in > bulk_1.out
echo 'Done.'

echo 'Running bulk_2.in...'
mpirun -np 1 $QE_BIN -in bulk_2.in > bulk_2.out
echo 'Done.'

echo 'Running bulk_3.in...'
mpirun -np 1 $QE_BIN -in bulk_3.in > bulk_3.out
echo 'Done.'

echo 'Running bulk_4.in...'
mpirun -np 1 $QE_BIN -in bulk_4.in > bulk_4.out
echo 'Done.'

echo 'Running bulk_5.in...'
mpirun -np 1 $QE_BIN -in bulk_5.in > bulk_5.out
echo 'Done.'

echo 'Running bulk_6.in...'
mpirun -np 1 $QE_BIN -in bulk_6.in > bulk_6.out
echo 'Done.'

echo 'Running bulk_7.in...'
mpirun -np 1 $QE_BIN -in bulk_7.in > bulk_7.out
echo 'Done.'

echo 'Running bulk_8.in...'
mpirun -np 1 $QE_BIN -in bulk_8.in > bulk_8.out
echo 'Done.'

