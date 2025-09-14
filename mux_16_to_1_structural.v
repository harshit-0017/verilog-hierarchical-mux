//-----------------------------------------------------------------------------
// Module: mux_16_to_1_structural
// Author: Harshit Prajesh
// Date:   15-Sep-2025
// Desc:   A 16-to-1 multiplexer built hierarchically from five instances
//         of a 4-to-1 MUX, demonstrating structural modeling.
//-----------------------------------------------------------------------------
module mux_16_to_1_structural (
    input  wire [15:0] i,
    input  wire [3:0]  sel,
    output wire        y
);

    // Internal wire to connect the first stage of MUXes to the final one.
    // Using a descriptive name is better than a single letter like 't'.
    wire [3:0] stage1_out;

    // --- First Stage: Four MUXes select based on the lower 2 select bits ---
    // Use explicit, named port mapping (.port_name(signal_name)).
    mux_4_to_1_behavioral MUX0 (
        .i(i[3:0]), .sel(sel[1:0]), .y(stage1_out[0])
    );

    mux_4_to_1_behavioral MUX1 (
        .i(i[7:4]), .sel(sel[1:0]), .y(stage1_out[1])
    );

    mux_4_to_1_behavioral MUX2 (
        .i(i[11:8]), .sel(sel[1:0]), .y(stage1_out[2])
    );

    mux_4_to_1_behavioral MUX3 (
        .i(i[15:12]), .sel(sel[1:0]), .y(stage1_out[3])
    );

    // --- Final Stage: One MUX selects from the first stage's outputs ---
    // This MUX uses the upper 2 select bits to make the final choice.
    mux_4_to_1_behavioral MUX_FINAL (
        .i(stage1_out), .sel(sel[3:2]), .y(y)
    );

endmodule
