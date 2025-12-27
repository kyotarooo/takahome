##############################################
# ecutoff(wfc)の収束性を見るためのグラフ
##############################################
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import pandas as pd
import re

# データの定義
data_str = """
Ecut: 40   Energy: -1000.60750702  Stress: 194.90     Time: 37s
Ecut: 50   Energy: -1000.61431177  Stress: 196.97     Time: 40s
Ecut: 60   Energy: -1000.61573138  Stress: 196.69     Time: 46s
Ecut: 70   Energy: -1000.61838500  Stress: 196.78     Time: 57s
Ecut: 80   Energy: -1000.61948346  Stress: 197.27     Time: 61s
Ecut: 90   Energy: -1000.61976934  Stress: 197.47     Time: 67s
Ecut: 100  Energy: -1000.61985896  Stress: 197.32     Time: 82s
"""

# パース処理
data = []
for line in data_str.strip().split('\n'):
    match = re.search(r"Ecut:\s+(\d+)\s+Energy:\s+([-\d\.]+)\s+Stress:\s+([-\d\.]+)\s+Time:\s+(\d+)s", line)
    if match:
        data.append({
            "Ecut (Ry)": int(match.group(1)),
            "Total Energy (Ry)": float(match.group(2)),
            "Stress": float(match.group(3)),
            "Time (s)": int(match.group(4))
        })

df = pd.DataFrame(data)

# 基準（100Ry）との差分を計算 (単位: meV)
e_final = df["Total Energy (Ry)"].iloc[-1]
df["Energy Diff (meV)"] = (df["Total Energy (Ry)"] - e_final) * 13.6057 * 1000 

# プロット作成
fig, axes = plt.subplots(3, 1, figsize=(8, 12), sharex=True)

# 1. Energy
axes[0].plot(df["Ecut (Ry)"], df["Total Energy (Ry)"], 'o-', color='tab:blue', label='Total Energy')
axes[0].set_ylabel('Total Energy (Ry)', fontsize=12)
axes[0].set_title('Convergence Test: Cutoff Energy', fontsize=14)
axes[0].grid(True)

# エネルギー差分（右軸）
ax0_twin = axes[0].twinx()
ax0_twin.plot(df["Ecut (Ry)"], df["Energy Diff (meV)"], 'o--', color='tab:red', alpha=0.5)
ax0_twin.set_ylabel('Diff from 100Ry (meV)', color='tab:red', fontsize=12)
ax0_twin.tick_params(axis='y', labelcolor='tab:red')

# 3. Time
axes[1].plot(df["Ecut (Ry)"], df["Time (s)"], '^-', color='tab:purple')
axes[1].set_ylabel('Time (s)', fontsize=12)
axes[1].set_xlabel('Wavefunction Cutoff (Ry)', fontsize=12)
axes[1].set_title('Computational Cost', fontsize=14)
axes[1].grid(True)

plt.tight_layout()
output_filename = 'cutoff_convergence.png'
plt.savefig(output_filename)
print(f"グラフを保存しました: {output_filename}")
plt.show() # または plt.savefig('cutoff_convergence.png')