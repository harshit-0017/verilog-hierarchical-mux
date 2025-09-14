//-----------------------------------------------------------------------------
// Module: mux_4_to_1_structural
// Author: Harshit Prajesh
// Date:   15-Sep-2025
// Desc:   A 4-to-1 multiplexer built hierarchically from three instances
//         of a 2-to-1 MUX, demonstrating structural modeling.
//-----------------------------------------------------------------------------
module mux_4_to_1_structural (
    input  wire [3:0] i,
    input  wire [1:0] sel,
    output wire       y
);

    // Internal wires to connect the first stage to the final stage.
    // Descriptive names make the purpose clear.
    wire stage1_out_0;
    wire stage1_out_1;

    // --- First Stage: Two MUXes controlled by the LSB of the select line (sel[0]) ---
    // Using explicit, named port mapping for safety and readability.
    mux_2_to_1_behavioral MUX0 (
        .i({i[1], i[0]}),   // Combine i[1] and i[0] into a 2-bit vector for the input
        .sel(sel[0]),
        .y(stage1_out_0)
    );

    mux_2_to_1_behavioral MUX1 (
        .i({i[3], i[2]}),   // Combine i[3] and i[2] into a 2-bit vector
        .sel(sel[0]),
        .y(stage1_out_1)
    );

    // --- Final Stage: One MUX controlled by the MSB of the select line (sel[1]) ---
    // This MUX selects between the outputs of the first stage.
    mux_2_to_1_behavioral MUX_FINAL (
        .i({stage1_out_1, stage1_out_0}), // Combine the intermediate wires for the input
        .sel(sel[1]),
        .y(y)
    );

endmodule