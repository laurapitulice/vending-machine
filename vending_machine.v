`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/17/2026 11:47:40 PM
// Design Name: 
// Module Name: vending_machine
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


module vending_machine(
    input clk, rst, b, m,
    output reg out // Declarat ca reg pentru a fi folosit in always block
);

reg [3:0] state, next_state;
wire [1:0] coin_input = {b, m}; 

// State Encoding
localparam q0=4'd0, q1=4'd1, q2=4'd2, q3=4'd3, q4=4'd4, 
           q5=4'd5, q6=4'd6, q7=4'd7, q8=4'd8;

// Sequential Logic: State Transition
always @(posedge clk) begin
    if(rst) 
        state <= q0;
    else    
        state <= next_state;
end

// Combinational Logic: Next State Logic
always @(*) 
begin
    next_state = state; // Default to stay in current state
    
    case(state)
        // Cumulative State 0 - 2.5 lei
        q0, q1, q2, q3, q4, q5: begin
            case(coin_input)
                2'b01:   next_state = state + 4'd1; // +0.5 Lei
                2'b10:   next_state = state + 4'd2; // +1.0 Leu
                2'b11:   next_state = state + 4'd3; // +1.5 Lei
                default: next_state = state;
            endcase
        end
        // Dispense States
        q6: next_state = q0; // Rest 0
        q7: next_state = q1; // Rest 0.5
        q8: next_state = q2; // Rest 1.0
        
        default: next_state = q0;
    endcase
end

// 3. Output Logic (Moore Style)
always @(negedge clk) 
begin
    if (state == q6 || state == q7 || state == q8) 
        out = 1'b1;
    else 
        out = 1'b0;
end

endmodule
