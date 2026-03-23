`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.01.2026 10:19:22
// Design Name: 
// Module Name: fourbit_flag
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


module fourbit_flag(
    input clk,
    input reset,

    input [3:0] alu_out,
    input carry_in,
    input [3:0] a,
    input [3:0] b,

    output reg zero,
    output reg negative,
    output reg carry,
    output reg overflow
);

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            zero     <= 1'b0;
            negative <= 1'b0;
            carry    <= 1'b0;
            overflow <= 1'b0;
        end
        else begin
            // Zero flag
            zero <= (alu_out == 4'b0000);

            // Negative flag (sign bit)
            negative <= alu_out[3];

            // Carry flag
            carry <= carry_in;

            // Overflow flag (signed overflow)
            overflow <= (~(a[3] ^ b[3])) & (a[3] ^ alu_out[3]);
        end
    end

endmodule

