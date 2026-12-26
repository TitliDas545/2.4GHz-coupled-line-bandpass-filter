# 2.4 GHz 3rd-Order Microstrip Coupled-Line Bandpass Filter (CST Studio Suite)

A complete, reproducible **CST Studio Suite** project for a 3rd-order Chebyshev parallel-coupled microstrip bandpass filter centred at **2.4 GHz** on FR-4. Includes a **runnable VBA macro** so anyone can regenerate the exact 3D model and run the S-parameter simulation automatically.

---

## 🚀 How to Run in CST Studio Suite
1. Open **CST Studio Suite** and create a new **Planar Filter** template (1.0 – 4.0 GHz).
2. Open **Macros → Open VBA Macro Editor**.
3. Copy and paste `cst/coupled_line_bpf_2p4GHz.bas` and press **F5 (Run)**.
4. Increase `W_sub` in the Parameter List if needed so Port 2 has ample margin, then start the **Time Domain Solver**.
5. View `1D Results → S-Parameters` to inspect $S_{11}$ and $S_{21}$.

---

## 📐 Design Specifications

| Parameter | Value |
| :--- | :--- |
| **Topology** | 3rd-Order Parallel-Coupled Microstrip Line |
| **Centre Frequency ($f_0$)** | 2.40 GHz (ISM Band) |
| **Fractional Bandwidth ($FBW$)** | 10% |
| **Substrate** | FR-4 Lossy ($\varepsilon_r = 4.4$, $\tan\delta = 0.02$, $h = 1.6\text{ mm}$) |
| **Copper Thickness ($t$)** | 0.035 mm |
| **Feedline Width ($W_{50}$)** | 3.06 mm (50 $\Omega$) |
| **Section 1 & 4 ($W_1, S_1, L_1$)** | 2.12 mm, 0.28 mm, 16.8 mm |
| **Section 2 & 3 ($W_2, S_2, L_2$)** | 2.80 mm, 1.05 mm, 16.5 mm |

---

## 🖼️ Simulation Results
*(Replace these links with your own screenshots after running the macro in CST.)*

* **3D Layout:** `![3D Layout](images/3d_layout.png)`
* **S-Parameters ($S_{11}$ & $S_{21}$):** `![S-Parameters](images/s_parameters.png)`
