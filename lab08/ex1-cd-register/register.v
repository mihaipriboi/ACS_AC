module register(
        input               clk,
        input               rst,
        input               oe,
        input               we,
        input [width-1 : 0] in,
        output[width-1 : 0] out,
        output[width-1 : 0] disp_out
    );

    parameter width = 16;

    reg [width-1 : 0] data;

    // synchronous reset (active high) has priority over the write
    always @(posedge clk)
        if (rst)
            data <= 0;
        else if (we)
            data <= in;

    // oe acts immediately, without waiting for the clock
    assign out      = oe ? data : 0;
    assign disp_out = data;

endmodule
