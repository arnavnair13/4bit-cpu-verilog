`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.03.2026 11:11:03
// Design Name: 
// Module Name: top_module_tb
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


module tb_top_module_rtl;

    reg clk, reset, load;
    reg [1:0] alu_sel;
    reg [3:0] data_in;
    wire [3:0] acc_out;
    wire zero, negative, carry, overflow;

    top_module_rtl DUT (
        .clk(clk),
        .reset(reset),
        .load(load),
        .alu_sel(alu_sel),
        .data_in(data_in),
        .acc_out(acc_out),
        .zero(zero),
        .negative(negative),
        .carry(carry),
        .overflow(overflow)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        reset = 1; load = 0; alu_sel = 0; data_in = 0;
        #10 reset = 0;

        // ADD
        data_in = 4'd3; alu_sel = 2'b00; load = 1; #10;
        data_in = 4'd4; #10;
        data_in = 4'd5; #10;

        // SUB
        data_in = 4'd2; alu_sel = 2'b01; #10;
        data_in = 4'd6; #10;

        // AND
        data_in = 4'b1010; alu_sel = 2'b10; #10;
        data_in = 4'b1100; #10;

        // OR
        data_in = 4'b0101; alu_sel = 2'b11; #10;
        data_in = 4'b0011; #10;

        // load = 0 check
        load = 0; data_in = 4'd15; alu_sel = 2'b00; #10;

        // reset check
        reset = 1; #10;
        reset = 0; #10;

        $finish;
    end

endmodule