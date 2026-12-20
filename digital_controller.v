// Module: digital_controller
// Description: Synthesizable gated 2-input AND controller with active-high reset
// Standard: IEEE 1364-2001 Verilog

module digital_controller (
    input  wire reset,           // Active-high reset (1 = force output to 0)
    input  wire enable,          // Active-high enable (1 = allow logic evaluation)
    input  wire input_a,         // 1-bit logic operand A
    input  wire input_b,         // 1-bit logic operand B
    output reg  expected_output  // 1-bit gated AND output
);

    // Combinational logic block with complete branch coverage (no inferred latches)
    always @(*) begin
        if (reset) begin
            expected_output = 1'b0;
        end else if (enable) begin
            expected_output = input_a & input_b;
        end else begin
            expected_output = 1'b0;
        end
    end

endmodule