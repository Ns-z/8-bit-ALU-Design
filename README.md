Projeniz için GitHub'da kullanabileceğiniz, sade, profesyonel ve kısa bir `README.md` taslağı:

---

# 8-Bit ALU Design (VHDL / Verilog)

An 8-bit **Arithmetic Logic Unit (ALU)** design implemented in **VHDL / Verilog** and CMOS transistor-level schematic design using the **SkyWater 130nm PDK**.

This project was developed as part of the *Introduction to Digital Microelectronic Circuits* course at **Gebze Technical University**.

---

<img width="1085" height="756" alt="resim" src="https://github.com/user-attachments/assets/091c9460-a6fd-42e6-a227-2327a9e021db" />


## 📌 Features & Architecture

* **Inputs:** `A[7:0]`, `B[7:0]`, `OPCODE[2:0]` (Selector)
* **Output:** `MuxOut[7:0]`
* **Operating Frequency:** 100 MHz (min.)
* **CMOS Ratio:** $\mu_p / \mu_n = 2.5$ (Balanced PMOS/NMOS propagation delay)

### Supported Operations (Opcode Map)

| Opcode (`C[2:0]`) | Operation | Description |
| --- | --- | --- |
| `000` | **INV** | Bitwise NOT (`~A`) |
| `001` | **GND** | Zero Output (`8'b00000000`) |
| `010` | **OR** | Bitwise OR (`A | B`) |
| `011` | **AND** | Bitwise AND (`A & B`) |
| `100` | **XOR** | Bitwise XOR (`A ^ B`) |
| `101` | **MULT** | 4x4 Unsigned Multiplier (`A[3:0] * B[3:0]`) |
| `110` | **ADD** | 8-Bit Addition (`A + B`) |
| `111` | **SUB** | 8-Bit Subtraction (`A - B`) |

---

## 📊 Key Specifications & Metrics

* **Technology:** SkyWater 130nm PDK
* **Total Estimated Area:** ~11.68 $\mu m^2$
* **Propagation Delays (LSB):**
* Inverter: `0.20 ns`
* XOR Gate: `0.33 ns`
* 8-Bit Adder / Subtractor: `0.43 ns`



---

## 🛠️ Tools Used

* **HDL Simulation & Synthesis:** Intel Quartus Prime & ModelSim
* **Schematic Capture & SPICE Analysis:** Xschem & Ngspice
* **Process Technology:** SkyWater 130nm CMOS PDK

---

## 👥 Authors / Contributors

* **Enes Gazioğlu**
* **Korhan Aydoğmuş**
* **Mehmet Batuhan Abay**
* **Cesur Bayram**

*Department of Electronics Engineering, Gebze Technical University*
