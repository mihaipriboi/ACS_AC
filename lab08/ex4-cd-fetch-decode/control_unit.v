// Unitatea de comandă: etapele FETCH și DECODE (biții instrucțiunii sunt amestecați, vezi enunțul).
module control_unit(
    input clk,
    input rst,                  // reset activ pe 0
    input [15:0] ir,            // conținutul registrului de instrucțiuni (cu biții amestecați)
    output reg regs_oe,
    output reg regs_we,
    output reg [2:0] regs_addr,
    output reg ram_we,
    output reg ram_oe,
    output reg ma_oe,
    output reg ma_we,
    output reg pc_oe,
    output reg pc_we,
    output reg ir_we,
    output reg ir_oe,           // 1 în starea DECODE (aici se verifică câmpurile de mai jos)
    output reg [6:0] opc,
    output reg d,
    output reg [1:0] mod,
    output reg [2:0] rg,
    output reg [2:0] rm
);

// Definiți aici celelalte stări
localparam INIT = 0;
localparam FETCH = 1;       // MA <- PC
localparam FETCH1 = 2;      // memory read at the address in MA, the word is ready one cycle later
localparam FETCH2 = 3;      // IR <- M[MA]
localparam DECODE = 4;

reg [7:0] state, next_state;

always @(posedge clk, negedge rst) begin
    if (!rst) state <= INIT;
    else state <= next_state;
end

always @(*) begin
    regs_oe = 0;
    regs_we = 0;
    regs_addr = 0;
    ram_we = 0;
    ram_oe = 0;
    ma_oe = 0;
    ma_we = 0;
    pc_oe = 0;
    pc_we = 0;
    ir_oe = 0;
    ir_we = 0;
    opc = 0;
    d = 0;
    mod = 0;
    rg = 0;
    rm = 0;

    case(state)
    INIT: next_state = FETCH;
    FETCH: begin
        pc_oe = 1;
        ma_we = 1;
        next_state = FETCH1;
    end
    FETCH1: begin
        ma_oe = 1;
        next_state = FETCH2;
    end
    FETCH2: begin
        ram_oe = 1;
        ir_we = 1;
        next_state = DECODE;
    end
    DECODE: begin
        // ir[15:0] holds IR2 IR15 IR6 IR13 IR0 IR3 IR11 IR10 IR4 IR14 IR7 IR5 IR1 IR12 IR8 IR9
        ir_oe = 1;
        opc = {ir[11], ir[3], ir[15], ir[10], ir[7], ir[4], ir[13]};   // IR0..IR6
        d = ir[5];                                                      // IR7
        mod = {ir[1], ir[0]};                                           // IR8, IR9
        rg = {ir[8], ir[9], ir[2]};                                     // IR10..IR12
        rm = {ir[12], ir[6], ir[14]};                                   // IR13..IR15
        next_state = DECODE;
    end

    default: next_state = INIT;
    endcase
end

endmodule
