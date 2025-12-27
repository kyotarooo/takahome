#!/bin/zsh
#PBS -N Qe_Vsi-4H
#PBS -l nodes=intca02:ppn=32
#PBS -e stderr.txt
#PBS -o stdout.txt

cd $PBS_O_WORKDIR
source /home/common/intel/oneapi/setvars.sh > /dev/null 2>&1
NPROCS=`wc -l < $PBS_NODEFILE`

QE_BIN=~/q-e/bin/pw.x
mkdir -p out

echo "Job started on $(hostname) at $(date)"
echo "Current directory: $(pwd)"
echo "Using ${NPROCS} cores."
export OMP_NUM_THREADS=32

# 4. ループ実行
# ./in/qe_vsi4h_*.in にマッチするファイルを順に処理
for file in ./in/qe_vsi4h_*.in; do
    
    # ファイル名からパスと拡張子を除く (例: qe_vsi4h_0)
    filename=$(basename "$file")
    name_no_ext="${filename%.*}"

    echo "------------------------------------------------------"
    echo "Running calculation for: ${filename}"
    echo "Start time: $(date)"

    # QEを実行
    mpirun -n 1 ${QE_BIN} -in "${file}" > "./out/${name_no_ext}.out"

    echo "Finished: ${filename} at $(date)"
done

echo "------------------------------------------------------"
echo "All calculations finished."
