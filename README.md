# 32-Bit Single-Cycle RISC-V Style Mini-CPU

Modular 32-bit single-cycle processor designed from scratch in SystemVerilog using a Modified Harvard architecture and verified in AMD/Xilinx Vivado.

## Architecture & Modules
- `rtl/sign_ext.sv`: 16-to-32-bit two's complement sign extender.
- `tb/tb_sign_ext.sv`: Behavioral simulation testbench.
