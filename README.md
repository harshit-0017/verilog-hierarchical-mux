Hierarchical 16-to-1 Multiplexer in Verilog
This project demonstrates the design and verification of a 16-to-1 multiplexer using a multi-level hierarchical approach, a core concept in modern digital design for FPGAs and ASICs. The design is built from the ground up, starting from primitive logic gates.

A single, robust, self-checking testbench is used to verify each level of the design, proving functional equivalence across different levels of abstraction.

Key Features
Hierarchical Design: Built from 2-to-1 and 4-to-1 MUX sub-modules.

Levels of Abstraction: Includes gate-level, structural, and behavioral models.

Robust Verification: A self-checking testbench with 100% coverage of the select lines provides an automated PASS/FAIL result.

Industry Best Practices: Uses named port mapping, clean coding style, and a "one module per file" structure.

Project Structure
mux_2_to_1_gate.v: Gate-level model of a 2-to-1 MUX (the base component).

mux_4_to_1_structural.v: Structural model of a 4-to-1 MUX built from the 2-to-1 MUX.

mux_16_to_1_structural.v: The top-level structural 16-to-1 MUX built from the 4-to-1 MUX.

tb_mux_16_to_1.v: The comprehensive, self-checking testbench for all versions.

How to Run the Simulation
This project can be compiled and run using a command-line tool like Icarus Verilog. From the root directory, run the following command to simulate the final, fully structural design:

iverilog -o my_sim.out tb_mux_16_to_1.v mux_16_to_1_structural.v mux_4_to_1_structural.v mux_2_to_1_gate.v
vvp my_sim.out
