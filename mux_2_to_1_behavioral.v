//-----------------------------------------------------------------------------
// Module: mux_2_to_1_behavioral
// Author: Harshit Prajesh
// Date:   15-Sep-2025
// Desc:   A simple 2-to-1 multiplexer using a behavioral assignment.
//         This is a reusable building block.
//-----------------------------------------------------------------------------
module mux_2_to_1_behavioral (
    input  wire [1:0] i,
    input  wire       sel,
    output wire       y
);

    // Behavioral description of a 2-to-1 MUX
    assign y = i[sel];

endmodule
