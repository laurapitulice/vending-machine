`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/17/2026 11:49:49 PM
// Design Name: 
// Module Name: vending_machine_tb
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

module vending_machine_tb();
reg clk, rst, b, m;
wire out;

// Ceas cu perioada de 10 unitati
initial begin
    clk = 0;
    forever #5 clk = !clk;
end

initial begin
    rst = 1; b = 0; m = 0;
    #12 rst = 0; 
    
    #10 b = 0; m = 1; // +0.5 (q1)
    #10 b = 1; m = 0; // +1.0 (q3)
    #10 b = 1; m = 1; // +1.5 (q6->q0), out = 1

    #10 b = 0; m = 1; // +0.5 (q1)
    #10 b = 1; m = 0; // +1.0 (q3)
    #10 b = 0; m = 1; // +0.5 (q4)
    #10 b = 1; m = 1; // +1.5 (q7), out = 1

    #10 b = 1; m = 1; // +1.5 (q5)
    #10 b = 1; m = 1; // +1.5 (q8). out = 1
    
    #10 b = 1; m = 1; // Suntem in q2 (restul de la q8), +1.5 -> q5 (2.5 lei)
  
    
    #10 b = 0; m = 0;
    #20 rst = 1;
    #20 $stop;

end

vendingmachine dut(
    .clk(clk),
    .rst(rst),
    .b(b),
    .m(m),
    .out(out)
);
endmodule