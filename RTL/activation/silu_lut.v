module silu_lut (
    input  wire signed [15:0] x_in,
    output reg  signed [15:0] y_out
);

    // Q4.12 input range: -4.0 to +4.0
    // LUT interval: 1/16 = 256 Q4.12 units

    reg signed [15:0] lut [0:128];

    integer offset;
    integer index;
    integer remainder;
    integer difference;
    integer product;
    integer adjustment;
    integer result;

    initial begin
        $readmemh("rtl/activation/silu_lut.mem", lut);
    end

    always @(*) begin
        if (x_in <= -16'sd16384) begin
            y_out = lut[0];
        end
        else if (x_in >= 16'sd16384) begin
            y_out = lut[128];
        end
        else begin
            offset = $signed(x_in) + 16384;
            index = offset / 256;
            remainder = offset % 256;

            difference = $signed(lut[index + 1])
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
