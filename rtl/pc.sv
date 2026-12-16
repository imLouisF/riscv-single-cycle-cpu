module pc (
    input  logic        clk,
    input  logic        rst,
    output logic [31:0] addr
);

    always_ff @(posedge clk) begin
        if (rst)
            addr <= 32'd0;
        else
            addr <= addr + 32'd4;
    end

endmodule