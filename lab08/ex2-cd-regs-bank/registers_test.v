`timescale 1ns / 1ps
// Testbench pentru bancul de registre (îl puteți modifica). "Run" îl simulează împreună cu registers.v.
module registers_test;
    reg clk = 0, oe, we;
    reg [2:0] addr, disp_addr;
    reg [15:0] in;
    wire [15:0] out, disp_out;

    registers uut(.clk(clk), .oe(oe), .we(we), .addr(addr), .in(in), .out(out), .disp_addr(disp_addr), .disp_out(disp_out));

    always #5 clk = ~clk;

    initial begin
        $display("timp  we oe addr in    | out   | disp_addr disp_out");
        $monitor("%4d   %b  %b  %0d   %h  | %h  |     %0d     %h", $time, we, oe, addr, in, out, disp_addr, disp_out);
        oe = 0; we = 0; addr = 0; in = 0; disp_addr = 0;
        #2 we = 1; addr = 0; in = 16'h000a;     // RA = 000a la frontul de la t=5
        #10 addr = 1; in = 16'h000b;            // RB = 000b
        #10 addr = 7; in = 16'h00bb;            // BB = 00bb
        #10 we = 0; oe = 1; addr = 1;           // out = RB
        #10 oe = 0;                             // out = 0000
        #3 disp_addr = 7;                       // disp_out = BB imediat, fără să aștepte ceasul
        #10 $finish;
    end
endmodule
