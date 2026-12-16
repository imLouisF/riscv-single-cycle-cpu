module tb_pc;

    logic        clk, rst;
    logic [31:0] addr;
    int          errores = 0;

    pc dut (
        .clk  (clk),
        .rst  (rst),
        .addr (addr)
    );

    // Generador de reloj: periodo de 10 unidades
    initial clk = 0;
    always #5 clk = ~clk;

    task automatic revisar(input logic [31:0] esperado);
        if (addr !== esperado) begin
            $display("FALLO: addr=%h (esperado %h) en t=%0t", addr, esperado, $time);
            errores++;
        end else begin
            $display("OK:    addr=%h en t=%0t", addr, $time);
        end
    endtask

    initial begin
        rst = 1;                        // reset activo desde el inicio
        @(posedge clk); #1;  revisar(32'd0);

        rst = 0;                        // el PC empieza a contar
        @(posedge clk); #1;  revisar(32'd4);
        @(posedge clk); #1;  revisar(32'd8);
        @(posedge clk); #1;  revisar(32'd12);

        rst = 1;                        // reset en medio de la cuenta
        @(posedge clk); #1;  revisar(32'd0);

        rst = 0;
        @(posedge clk); #1;  revisar(32'd4);

        if (errores == 0) $display("TODAS LAS PRUEBAS PASARON");
        else              $display("%0d PRUEBAS FALLARON", errores);
        $finish;
    end

endmodule