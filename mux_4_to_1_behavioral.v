//-----------------------------------------------------------------------------
// Module: mux_4_to_1_behavioral
// Author: Harshit Prajesh
// Date:   15-Sep-2025
// Desc:   A 4-to-1 multiplexer using a single behavioral assignment. This
//         module will be used as a building block for larger, hierarchical
//         designs.
//-----------------------------------------------------------------------------
module mux_4_to_1_behavioral (
    input  wire [3:0] i,
    input  wire [1:0] sel,
    output wire       y
);

    // Concurrently assign the selected input bit to the output.
    // This is the most optimal and readable way to describe this function.
    assign y = i[sel];

endmodule