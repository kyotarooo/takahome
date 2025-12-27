# Project title
 bulk

## Purpose
bulkの形成エネルギーを様々な原子数で検討

## Background
欠陥の形成エネルギーを求めたい
## Directory structure
- in/       :input
- out/      :output
- out_bulk  :qeのsavedata

## How to run

## Important notes

## Status






例
# forcedipole_4HSiC_vacancy

## Purpose
4H-SiC vacancy の elastic dipole を
DFT + Kelvin Green function で評価する

## Directory
- src/      : 共通ライブラリ
- scripts/  : 実行用スクリプト
- input/    : 計算入力
- output/   : 計算結果（git管理しない）
- analysis/ : RMSE・フィッティング
- figures/  : 発表用図

## How to run
1. QE 計算
   ```bash
   qsub scripts/submit_qe.pbs
