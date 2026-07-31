**Project Overview: **
  This project involves the design, synthesis, and simulation of a 4-bit synchronous Up/Down Counter operating within the range of 4 to 14 (binary: 0100 to 1110). The design is implemented at the structural level by instantiating four JK Flip-Flop modules and integrating them with combinational logic gates. The excitation logic for the J and K inputs was derived using Karnaugh map (K-map) minimization.
**Technical Specifications:**
  Circuit Type: Synchronous Up/Down Counter.
  Counting Range: 4 $\rightarrow$ 14 (Decimal) / 0100 $\rightarrow$ 1110 (Binary).
  Core Components: 4x JK Flip-Flops, Combinational Logic Gates (AND, OR, NOT).
  Control Signals:
    clk: Clock signal for synchronous operation.
    rst: Asynchronous (or synchronous) reset to initialize the counter to state 4 (0100).
    up_down: Direction control (e.g., 1 for counting up, 0 for counting down).
**Software & Tools:**
  Development IDE: Microchip Libero SoC.
  Simulation Tool: Mentor/Siemens ModelSim (for Testbench execution and waveform verification).
  Hardware Description Language (HDL): Verilog HDL.
