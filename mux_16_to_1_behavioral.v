//-----------------------------------------------------------------------------
// Module: mux_16_to_1_behavioral
// Author: Harshit Prajesh
// Date:   15-Sep-2025
// Desc:   A 16-to-1 multiplexer using a single concurrent assignment.
//-----------------------------------------------------------------------------
module mux_16_to_1_behavioral (
    input  wire [15:0] i,
    input  wire [3:0]  sel,
    output wire        y
);

    // Concurrently assign the selected input bit to the output
    assign y = i[sel];

endmodule
