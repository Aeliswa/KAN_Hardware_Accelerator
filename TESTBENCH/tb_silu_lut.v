`timescale 1ns/1ps

module tb_silu_lut;

    reg signed [15:0] x_in;
    wire signed [15:0] y_out;

    integer i;
    integer errors;

    reg signed [15:0] expected [0:8];

    silu_lut dut (
        .x_in(x_in),
        .y_out(y_out)
    );

    initial begin
        errors = 0;

        // Expected Q4.12 SiLU values
        expected[0] = -295;  // -4.0
        expected[1] = -278;  // -3.0
        expected[2] = -194;  // -2.0
        expected[3] = -111;  // -1.0
        expected[4] = 0;     //  0.0
        expected[5] = 2989;  //  1.0
        expected[6] = 7175;  //  2.0
        expected[7] = 11933; //  3.0
        expected[8] = 16201; //  4.0

        $display("SiLU LUT RTL Verification");
        $display("-------------------------");

        for (i = 0; i < 9; i = i + 1) begin
            x_in = -16384 + (i * 4096);
            #10;

            $display(
                "Input: %0d | Output: %0d | Expected: %0d",
                x_in, y_out, expected[i]
            );

            if (y_out !== expected[i]) begin
                errors = errors + 1;
                $display("FAIL");
            end
            else begin
                $display("PASS");
            end
        end

        $display("-------------------------");

        if (errors == 0)
            $display("ALL TESTS PASSED");
        else
            $display("FAILED TESTS: %0d", errors);

        $finish;
    end

endmodule
