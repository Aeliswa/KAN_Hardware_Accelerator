module silu_lut (
    input wire signed [15:0] x_in,
    output reg signed [15:0] y_out
);
    reg signed [15:0] lut [0:128];

    integer offset, index, remainder;
    integer difference, product, adjustment, result;

    initial begin
        $readmemh("RTL/activation/silu_lut.mem", lut);
    end

    always @(*) begin
        offset = 0;
        index = 0;
        remainder = 0;
        difference = 0;
        product = 0;
        adjustment = 0;
        result = 0;
        y_out = 0;

        if (x_in <= -16'sd16384)
            y_out = lut[0];
        else if (x_in >= 16'sd16384)
            y_out = lut[128];
        else begin
            offset = $signed(x_in) + 16384;
            index = offset / 256;
            remainder = offset % 256;

            difference = $signed(lut[index+1])
                       - $signed(lut[index]);
            product = difference * remainder;

            if (product >= 0)
                adjustment = (product + 128) / 256;
            else
                adjustment = -((-product + 128) / 256);

            result = $signed(lut[index]) + adjustment;
            y_out = result[15:0];
        end
    end
endmodule
