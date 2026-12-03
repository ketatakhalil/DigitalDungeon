// 6CCE3LOD Coursework 3 - Task 1: The Memory Lock
// Write your own Verilog implementation in this file.
//
// Required module name: task1
// Inputs:  d[3:0], e, passwd[3:0]
// Outputs: q[3:0], out1
// Keep these case-sensitive port names and widths.
//================================
// Fill this file to implement the required functionality.
module task1 (
    input      [3:0] d,
    input            e,
    input      [3:0] passwd,
    output reg [3:0] q,
    output           out1
);

    // 4-bit transparent D latch (no clock or reset)
    always @(*) begin
        if (e) begin
            q = d;
        end
    end

    // Continuous 4-bit equality comparator
    assign out1 = (q == passwd);

endmodule
