module registers(
        input clk,
        input oe,
        input we,
        input [addr_width-1 : 0]    addr,
        input [width-1 : 0]         in,
        output[width-1 : 0]         out,
        output[width-1 : 0]         disp_out,
        input [addr_width-1 : 0]    disp_addr
    );

    parameter width = 16;
    parameter depth = 8;
    parameter addr_width = 3;

    // depth registers of width bits: 0 = RA, 1 = RB, ..., 7 = BB
    reg [width-1 : 0] regs [depth-1 : 0];

    // only the register selected by addr is written
    always @(posedge clk)
        if (we)
            regs[addr] <= in;

    // bus read port, gated by oe
    assign out      = oe ? regs[addr] : 0;
    // display port, independent of oe and of the clock
    assign disp_out = regs[disp_addr];

endmodule
