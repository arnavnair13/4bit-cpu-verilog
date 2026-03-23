`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.01.2026 22:58:11
// Design Name: 
// Module Name: fourbit_reg_rtl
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


module fourbit_reg_rtl(
   input clk,
   input reset,
   input load,
   input [3:0]data_in,
   output reg [3:0]data_out
    );
    always@(posedge clk or posedge reset)begin // begin ko daaalna kabhi bhulna mat uske bina end mein error aayega
    if(reset)
     data_out <= 4'b0000;
    else if (load)
     data_out <= data_in;
    end
endmodule
