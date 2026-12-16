module reg_file (
    input  logic        clk,
    input  logic        rst,
    input  logic        we3,       // habilitación de escritura (reg_write)
    input  logic [2:0]  a1,        // dirección de lectura 1 (rs1)
    input  logic [2:0]  a2,        // dirección de lectura 2 (rs2)
    input  logic [2:0]  a3,        // dirección de escritura (rd)
    input  logic [31:0] wd3,       // dato a escribir
    output logic [31:0] rd1,       // dato leído 1
    output logic [31:0] rd2        // dato leído 2
);

    logic [31:0] regs [0:7];       // 8 registros de 32 bits

    // Escritura: síncrona
    always_ff @(posedge clk) begin
        if (rst) begin
            for (int i = 0; i < 8; i++)
                regs[i] <= 32'd0;
        end else if (we3 && (a3 != 3'd0)) begin
            regs[a3] <= wd3;
        end
    end

    // Lectura: asíncrona (combinacional). R0 siempre vale 0
    assign rd1 = (a1 == 3'd0) ? 32'd0 : regs[a1];
    assign rd2 = (a2 == 3'd0) ? 32'd0 : regs[a2];

endmodule