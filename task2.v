// 6CCE3LOD Coursework 3 - Task 2: The Morse Gate
// Write your own Verilog implementation in this file.
//
// Required module name: task2
// Inputs:  send, reset, din (one bit each)
// Output:  out2 (one bit)
// Keep these case-sensitive port names and widths.
//================================
// Fill this file to implement the required functionality.
// 6CCE3LOD Coursework 3 - Task 2: The Morse Gate
// Required module name: task2
// Inputs:  send, reset, din (one bit each)
// Output:  out2 (one bit)

module task2 (
    input  send,
    input  reset,
    input  din,
    output out2
);

    // 5 states -> 3-bit state register
    localparam [2:0] S0 = 3'b000, // Reset / no match
                     S1 = 3'b001, // Matched "1"
                     S2 = 3'b010, // Matched "10"
                     S3 = 3'b011, // Matched "101"
                     S4 = 3'b100; // Matched "1011" (Unlocked)

    reg [2:0] state, next_state;

    // State register with asynchronous active-high reset
    always @(posedge send or posedge reset) begin
        if (reset)
            state <= S0;
        else
            state <= next_state;
    end

    // Next-state combinational logic
    always @(*) begin
        case (state)
            S0: next_state = din ? S1 : S0;
            S1: next_state = din ? S1 : S2;
            S2: next_state = din ? S3 : S0;
            S3: next_state = din ? S4 : S2;
            S4: next_state = din ? S1 : S2;
            default: next_state = S0;
        endcase
    end

    // Moore output logic (depends only on current state)
    assign out2 = (state == S4);

endmodule
