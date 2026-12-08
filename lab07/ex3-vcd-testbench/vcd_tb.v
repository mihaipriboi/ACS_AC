`timescale 1ns/1ps
module vcd_tb;
    reg  [7:0] b;
    reg  [7:0] y;
    reg  [0:0] mode;
    wire [7:0] res;
    wire [0:0] cout;
    wire [0:0] over;
    wire [0:0] z;
    design75 dut(.res(res), .cout(cout), .over(over), .z(z), .b(b), .y(y), .mode(mode));

    initial begin
        $dumpfile("waves.vcd");
        $dumpvars(0, vcd_tb.dut);

        // momentul 0: valorile inițiale
        b = 8'b11011110; y = 8'b10110110; mode = 1'b1;

        #2  b = 8'b00111111; y = 8'b01010000; mode = 1'b0;
        #8  b = 8'b00000010; y = 8'b10011110; mode = 1'b1;
        #3  b = 8'b00011001; y = 8'b01101111; mode = 1'b0;
        #3  b = 8'b00010000; y = 8'b00101010; mode = 1'b0;
        #11 b = 8'b00110000; y = 8'b10111001; mode = 1'b1;
        #11 b = 8'b10101110; y = 8'b11110111; mode = 1'b1;
        #4  b = 8'b00001110; y = 8'b11000011; mode = 1'b1;
        #12 b = 8'b01000010; y = 8'b01111010; mode = 1'b0;
        #7  b = 8'b11000100; y = 8'b11101010; mode = 1'b1;
        #12 b = 8'b10100001; y = 8'b11001100; mode = 1'b0;
        #12 b = 8'b11001100; y = 8'b00011101; mode = 1'b1;

        #2 $finish;
    end
endmodule
