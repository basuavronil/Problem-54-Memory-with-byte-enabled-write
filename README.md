# 32-Bit RAM with All-Case Byte Enable Control

A Verilog implementation of a 4x32-bit Synchronous RAM module (`ram_byte_enable_case_all`) featuring explicit byte-write enables (`byte_en[3:0]`). This architecture allows granular write access at the single-byte, half-word, 3-byte, and full 32-bit word levels.

---

## 📌 Features
* **Memory Depth & Width:** 4 entries, 32 bits wide each.
* **Synchronous Operations:** Both Write and Read operations are synchronized to the positive clock edge (`posedge clk`).
* **Byte-Mask Write Control:** Uses a complete 16-case Verilog `case` statement decoding `byte_en[3:0]` to enable selective byte updating while preserving remaining memory slice contents.
* **Synchronous Read Out:** Reads full 32-bit words when `we = 0`.

---

## 📁 Repository Structure

```text
├── ram_byte_enable_case_all.v   # Verilog Design Module (DUT)
├── ram_byte_enable_tb.v         # Testbench with $dumpvars and $monitor
└── README.md                    # Project documentation
```

## Waveform

## Simulation Terminals 
