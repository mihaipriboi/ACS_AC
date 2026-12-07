`timescale 1ns / 1ps
// Testbench pentru modulul register (îl puteți modifica). "Run" îl simulează împreună cu register.v.
module register_test;
    reg clk = 0, rst, oe, we;
    reg [15:0] in;
    wire [15:0] out, disp_out;

    register #(16) uut(.clk(clk), .rst(rst), .oe(oe), .we(we), .in(in), .out(out), .disp_out(disp_out));

    always #5 clk = ~clk;

    initial begin
        $display("timp  rst we oe  in    | out   disp_out");
        $monitor("%4d   %b   %b  %b  %h  | %h  %h", $time, rst, we, oe, in, out, disp_out);
        rst = 1; we = 0; oe = 0; in = 16'h0000;
        #12 rst = 0;
        #10 we = 1; in = 16'h1234;      // la frontul următor registrul memorează 1234
        #10 we = 0; oe = 1;             // out = 1234 (oe activ), disp_out = 1234
        #10 oe = 0;                     // out = 0000, disp_out rămâne 1234
        #10 we = 1; oe = 1; in = 16'hbeef;
        #10 we = 0; rst = 1;            // reset sincron: la frontul următor datele devin 0
        #10 rst = 0;
        #10 $finish;
    end
endmodule
