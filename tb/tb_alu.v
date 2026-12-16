module tb_alu;

    logic [31:0] a, b, result;
    logic        alu_op;
    int          errores = 0;

    alu dut (
        .a      (a),
        .b      (b),
        .alu_op (alu_op),
        .result (result)
    );

    task automatic probar(
        input logic [31:0] va,
        input logic [31:0] vb,
        input logic        op,
        input logic [31:0] esperado
    );
        a = va;  b = vb;  alu_op = op;
        #10;
        if (result !== esperado) begin
            $display("FALLO: a=%h b=%h op=%b -> result=%h (esperado %h)",
                      a, b, alu_op, result, esperado);
            errores++;
        end else begin
            $display("OK:    a=%h b=%h op=%b -> result=%h",
                      a, b, alu_op, result);
        end
    endtask

    initial begin
        probar(32'd5,        32'd3, 1'b0, 32'd8);          // 5 + 3
        probar(32'd5,        32'd3, 1'b1, 32'd2);          // 5 - 3
        probar(32'd3,        32'd5, 1'b1, 32'hFFFFFFFE);   // 3 - 5 = -2
        probar(32'd0,        32'd0, 1'b0, 32'd0);          // 0 + 0
        probar(32'd0,        32'd1, 1'b1, 32'hFFFFFFFF);   // 0 - 1 = -1
        probar(32'h7FFFFFFF, 32'd1, 1'b0, 32'h80000000);   // desborde

        if (errores == 0) $display("TODAS LAS PRUEBAS PASARON");
        else              $display("%0d PRUEBAS FALLARON", errores);
        $finish;
    end

endmodule