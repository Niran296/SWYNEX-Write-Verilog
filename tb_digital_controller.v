`timescale 1ns/1ps

module tb_digital_controller;

    reg  reset;
    reg  enable;
    reg  input_a;
    reg  input_b;
    wire expected_output;

    integer i;
    integer errors;
    reg exp_val;

    digital_controller dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .expected_output(expected_output)
    );

    initial begin
        errors = 0;
        $display("=== PART 1: Exhaustive 16-Case Practice Data Verification ===");
        $display("Case | reset enable input_a input_b | Expected | Observed | Status");
        $display("------------------------------------------------------------------");

        for (i = 0; i < 16; i = i + 1) begin
            {reset, enable, input_a, input_b} = i[3:0];
            #10;
            exp_val = (~reset) & enable & input_a & input_b;

            if (expected_output === exp_val) begin
                $display("T%02d  |   %b     %b       %b       %b    |    %b     |    %b     | PASS",
                         i + 1, reset, enable, input_a, input_b, exp_val, expected_output);
            end else begin
                $display("T%02d  |   %b     %b       %b       %b    |    %b     |    %b     | FAIL",
                         i + 1, reset, enable, input_a, input_b, exp_val, expected_output);
                errors = errors + 1;
            end
        end

        $display("\n=== PART 2: Validation Template Cases (T01 - T03) ===");

        reset = 1'b0; enable = 1'b1; input_a = 1'b1; input_b = 1'b1;
        #10;
        $display("[Validation T01 - Normal Input] reset=%b enable=%b a=%b b=%b -> Expected=1, Observed=%b",
                 reset, enable, input_a, input_b, expected_output);

        reset = 1'b0; enable = 1'b1; input_a = 1'bz; input_b = 1'b1;
        #10;
        $display("[Validation T02 - Missing Input] reset=%b enable=%b a=%b b=%b -> Expected=x, Observed=%b",
                 reset, enable, input_a, input_b, expected_output);

        reset = 1'b1; enable = 1'b1; input_a = 1'b1; input_b = 1'b1;
        #10;
        $display("[Validation T03 - Constraint Violation] reset=%b enable=%b a=%b b=%b -> Expected=0, Observed=%b",
                 reset, enable, input_a, input_b, expected_output);

        $display("\nTotal 16-row Truth Table Errors: %0d", errors);
        $finish;
    end

endmodule