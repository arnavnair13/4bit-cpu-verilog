`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.01.2026 22:29:13
// Design Name: 
// Module Name: top_module_rtl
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


module top_module_rtl(
    input clk,
    input reset,
    input load,
    input [1:0] alu_sel,
    input [3:0] data_in,
    output [3:0] acc_out,
    output zero,
    output negative,
    output carry,
    output overflow
);
    wire [3:0] alu_result;
    wire alu_carry;
    
    // Accumulator Register
    fourbit_reg_rtl ACC (
        .clk(clk),
        .reset(reset),
        .load(load),
        .data_in(alu_result),
        .data_out(acc_out)
    );
    
    // ALU
    fourbit_alu ALU (
        .a(acc_out),
        .b(data_in),
        .select(alu_sel),
        .alu_out(alu_result),
        .carry_out(alu_carry)
    );
    
    // Flags Register - UPDATED TO MATCH YOUR fourbit_flag MODULE
    fourbit_flag FLAGS (
        .clk(clk),
        .reset(reset),
        .alu_out(alu_result),      // ? Changed from alu_result to alu_out
        .carry_in(alu_carry),
        .a(acc_out),               // ? Added: input a
        .b(data_in),               // ? Added: input b
        .zero(zero),
        .negative(negative),
        .carry(carry),
        .overflow(overflow)
    );
endmodule
