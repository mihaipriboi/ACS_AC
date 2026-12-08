module uc #(
    parameter word_width  = 16,
    parameter state_width = 16
) (
    input  wire                     clk,
    input  wire                     rst,
    input  wire [word_width-1 : 0]  ri,
    input  wire [word_width-1 : 0]  ind,
    output reg  [2 : 0]             regs_addr,
    output reg                      regs_oe,
    output reg                      regs_we,
    output reg                      alu_oe,
    output reg                      alu_carry,
    output reg  [3 : 0]             alu_opcode,
    output reg                      ram_oe,
    output reg                      ram_we,
    output reg                      io_oe,
    output reg                      io_we,
    output reg                      cp_oe,
    output reg                      cp_we,
    output reg                      ind_sel,        // controls IND register input (0 = bus, 1 = alu flags)
    output reg                      ind_oe,
    output reg                      ind_we,
    output reg                      am_oe,
    output reg                      am_we,
    output reg                      aie_oe,
    output reg                      aie_we,
    output reg                      t1_oe,
    output reg                      t1_we,
    output reg                      t2_oe,
    output reg                      t2_we,
    output reg                      ri_oe,          // controls RI register output which generates the offset for Jcond instructions
    output reg                      ri_we,
    output wire [state_width-1 : 0] disp_state
);

    parameter RESET  = 0,
              FETCH0 = 1,       // AM <- CP
              FETCH1 = 2,       // memory read at the address in AM, the word is ready one cycle later
              FETCH2 = 3;       // RI <- M[AM]

    reg [state_width-1 : 0] state, next_state;

    assign disp_state = state;

    always @(posedge clk)
        if (rst)
            state <= RESET;
        else
            state <= next_state;

    always @(*) begin
        regs_addr  = 0;
        regs_oe    = 0;
        regs_we    = 0;
        alu_oe     = 0;
        alu_carry  = 0;
        alu_opcode = 0;
        ram_oe     = 0;
        ram_we     = 0;
        io_oe      = 0;
        io_we      = 0;
        cp_oe      = 0;
        cp_we      = 0;
        ind_sel    = 0;
        ind_oe     = 0;
        ind_we     = 0;
        am_oe      = 0;
        am_we      = 0;
        aie_oe     = 0;
        aie_we     = 0;
        t1_oe      = 0;
        t1_we      = 0;
        t2_oe      = 0;
        t2_we      = 0;
        ri_oe      = 0;
        ri_we      = 0;
        next_state = RESET;

        case (state)
            RESET:
                next_state = FETCH0;
            FETCH0: begin
                cp_oe = 1;
                am_we = 1;
                next_state = FETCH1;
            end
            FETCH1: begin
                am_oe = 1;
                next_state = FETCH2;
            end
            FETCH2: begin
                ram_oe = 1;
                ri_we  = 1;
                next_state = FETCH0;
            end
            default:
                next_state = RESET;
        endcase
    end

endmodule
