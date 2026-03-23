`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.01.2026 23:46:23
// Design Name: 
// Module Name: fourbit_reg_tb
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


module fourbit_reg_tb(

    );
    reg clk;
    reg reset;
    reg load;
    reg [3:0] data_in;
    wire [3:0] data_out;
    
    fourbit_regrtl uut (
    .clk(clk),
    .reset(reset),
    .load(load),
    .data_in(data_in),
    .data_out(data_out)
    
    );
    always #5 clk = ~clk ;
    initial begin
    clk = 0 ; # 10
    reset = 1; load = 0 ; data_in = 4'b0000 ; # 10;
    
    reset = 0 ; #10
    clk = 1 ; load = 1 ; data_in <= 4'b0101 ;#10; // load = 1 matlab load the regsiter 
    load = 0; # 10;
    
    clk = 1 ; load = 1 ; data_in <= 4'b1010 ; #10;
    load = 0 ; # 10;
    end
    
endmodule
