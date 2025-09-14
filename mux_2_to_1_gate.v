//-----------------------------------------------------------------------------
// Module: mux_2_to_1_gate
// Author: Harshit Prajesh
// Date:   14-Sep-2025
// Desc:   A 2-to-1 multiplexer using fundamental logic gates (AND, OR, NOT).
//         This is the lowest-level building block for the full hierarchy.
//-----------------------------------------------------------------------------
module mux_2_to_1_gate (
    input  wire i0,
    input  wire i1,
    input  wire sel,
    output wire y
);

    // Internal wires for gate connections with descriptive names
    wire sel_inv;
    wire path0_out;
    wire path1_out;

    // Logic implementation based on the standard MUX equation:
    // y = (i0 AND NOT sel) OR (i1 AND sel)
    // Each gate instance is given a unique name (e.g., INV0, AND0) for better debugging.
    not INV0 (sel_inv, sel);
    and AND0 (path0_out, i0, sel_inv);
    and AND1 (path1_out, i1, sel);
    or  OR0  (y, path0_out, path1_out);

endmodule
