module testbench;
    reg [5:0] p;
    reg [5:0] q;
    reg sub;
    wire [5:0] res;
    wire cout;
    wire v;
    wire zero;

    design82 dut(.p(p), .q(q), .sub(sub), .res(res), .cout(cout), .v(v), .zero(zero));

    reg ok;
    reg [5:0] exp_bx, exp_res;      // expected second operand and result
    reg exp_cout, exp_v, exp_zero;
    integer i, j, k;
    initial begin
        ok = 1;
        p = 0;
        q = 0;
        sub = 0;
        for (i = 0; i < 64; i = i + 1)
            for (j = 0; j < 64; j = j + 1)
                for (k = 0; k < 2; k = k + 1) begin
                    p = i; q = j; sub = k;
                    #10;
                    exp_bx = q ^ {6{sub}};
                    {exp_cout, exp_res} = p + exp_bx + sub;
                    exp_v = (p[5] == exp_bx[5]) && (exp_res[5] != p[5]);
                    exp_zero = (exp_res == 0);
                    if (res !== exp_res || cout !== exp_cout || v !== exp_v || zero !== exp_zero)
                        ok = 0;
                end

        if (ok) $display("PASS"); else $display("FAIL");
        $finish;
    end
endmodule
