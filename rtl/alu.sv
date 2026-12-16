module alu (
    input  logic [31:0] a,
    input  logic [31:0] b,
    input  logic        alu_op,    // 0 = suma, 1 = resta
    output logic [31:0] result
);

    always_comb begin
        case (alu_op)
            1'b0:    result = a + b;
            1'b1:    result = a - b;
            default: result = 32'b0;
        endcase
    end

endmodule