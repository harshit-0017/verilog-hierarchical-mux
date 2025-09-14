//-----------------------------------------------------------------------------
// Module: tb_mux_16_to_1
// Author: Harshit Prajesh
// Date:   15-Sep-2025
// Desc:   A professional, self-checking testbench for the 16-to-1 MUX.
//         It systematically checks all select lines, reports any errors,
//         and generates a VCD waveform file for visual debugging.
//-----------------------------------------------------------------------------
`timescale 1ns/1ps

module tb_mux_16_to_1;

    // 1. Declare testbench signals
    // Inputs to the DUT are declared as 'reg'
    reg  [15:0] i_tb;
    reg  [3:0]  sel_tb;
    // Outputs from the DUT are declared as 'wire'
    wire        y_tb;
    // Helper variables for the testbench
    integer     errors = 0;
    integer     k; // Loop variable for systematic testing

    // 2. Instantiate the Device Under Test (DUT)
    // Use named port mapping for clarity and to avoid errors.
    mux_16_to_1_structural dut (
        .i(i_tb),
        .sel(sel_tb),
        .y(y_tb)
    );

    // 3. Main test sequence and verification logic
    initial begin
        // --- Setup for Waveform Dumping ---
        $dumpfile("mux_waves.vcd");
        // Dump all signals in this testbench and any modules it contains
        $dumpvars(0, tb_mux_16_to_1);

        // --- Test Execution ---
        $display(">> Starting MUX Verification...");

        // Use a FOR loop to test all 16 select lines for 100% coverage
        for (k = 0; k < 16; k = k + 1) begin
            // Drive inputs with a random pattern for robustness
            i_tb = $random;
            sel_tb = k;
            #10; // Wait a small amount of time for the output to settle

            // --- SELF-CHECKING LOGIC (The most important part!) ---
            // Automatically compare the actual output to the expected output
            if (y_tb !== i_tb[sel_tb]) begin
                $display(">> ERROR: Mismatch at time %t!", $time);
                $display("   - Select line: %d", sel_tb);
                $display("   - Expected output: %b", i_tb[sel_tb]);
                $display("   - Actual output:   %b", y_tb);
                errors = errors + 1;
            end
        end

        // --- Final Summary Report ---
        if (errors == 0) begin
            $display(">> VERIFICATION PASSED: All %d tests completed with no errors.", k);
        end else begin
            $display(">> VERIFICATION FAILED: %d errors found.", errors);
        end

        $finish; // End the simulation
    end

endmodule