module tb_reg_file;

    logic        clk, rst, we3;
    logic [2:0]  a1, a2, a3;
    logic [31:0] wd3, rd1, rd2;
    int          errores = 0;

    reg_file dut (
        .clk(clk), .rst(rst), .we3(we3),
        .a1(a1), .a2(a2), .a3(a3),
        .wd3(wd3), .rd1(rd1), .rd2(rd2)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    task automatic revisar(input string nombre,
                           input logic [31:0] obtenido,
                           input logic [31:0] esperado);
        if (obtenido !== esperado) begin
            $display("FALLO %s: obtuve %h, esperaba %h", nombre, obtenido, esperado);
            errores++;
        end else begin
            $display("OK    %s: %h", nombre, obtenido);
        end
    endtask

    // Escribe un dato en un registro (un flanco de reloj)
    task automatic escribir(input logic [2:0] reg_n, input logic [31:0] dato);
        a3 = reg_n;  wd3 = dato;  we3 = 1;
        @(posedge clk); #1;
        we3 = 0;
    endtask

    initial begin
        we3 = 0; a1 = 0; a2 = 0; a3 = 0; wd3 = 0;
        rst = 1;
        @(posedge clk); #1;
        rst = 0;

        // 1. Tras el reset todo vale 0
        a1 = 3'd3; a2 = 3'd5; #1;
        revisar("reset R3", rd1, 32'd0);
        revisar("reset R5", rd2, 32'd0);

        // 2. Escribir R3 y R5, y leer los dos a la vez
        escribir(3'd3, 32'hAAAA5555);
        escribir(3'd5, 32'h12345678);
        a1 = 3'd3; a2 = 3'd5; #1;
        revisar("R3 por rd1", rd1, 32'hAAAA5555);
        revisar("R5 por rd2", rd2, 32'h12345678);

        // 3. R0 no se puede modificar
        escribir(3'd0, 32'hFFFFFFFF);
        a1 = 3'd0; #1;
        revisar("R0 sigue en 0", rd1, 32'd0);

        // 4. Con we3 = 0 no se escribe nada
        a3 = 3'd3; wd3 = 32'hDEADBEEF; we3 = 0;
        @(posedge clk); #1;
        a1 = 3'd3; #1;
        revisar("sin we3, R3 intacto", rd1, 32'hAAAA5555);

        // 5. Lectura asíncrona: cambio la dirección SIN flanco de reloj
        a1 = 3'd5; #1;
        revisar("lectura asincrona R5", rd1, 32'h12345678);

        // 6. Leer y escribir el mismo registro en el mismo ciclo
        a1 = 3'd3;  a3 = 3'd3;  wd3 = 32'h0000FFFF;  we3 = 1;  #1;
        revisar("antes del flanco (valor viejo)", rd1, 32'hAAAA5555);
        @(posedge clk); #1;
        we3 = 0;
        revisar("despues del flanco (valor nuevo)", rd1, 32'h0000FFFF);

        if (errores == 0) $display("TODAS LAS PRUEBAS PASARON");
        else              $display("%0d PRUEBAS FALLARON", errores);
        $finish;
    end

endmodule