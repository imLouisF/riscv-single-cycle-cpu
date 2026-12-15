`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07.12.2026 13:08:05
// Design Name: 
// Module Name: tb_sign_ext
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module tb_sign_ext;
    logic [15:0] imm;
    logic [31:0] imm_ext;
    
sign_ext dut (
    .imm     (imm),      // El pin .imm del chip va conectado al cable (imm) del testbench
    .imm_ext (imm_ext)   // El pin .imm_ext del chip va conectado al cable (imm_ext) del testbench
);

initial begin
imm = 16'h0005;
#10;
imm = 16'hFFFE;
#10;
imm = 16'h8000;
#10;
$finish;
end
endmodule
