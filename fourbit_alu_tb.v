`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.01.2026 00:52:14
// Design Name: 
// Module Name: fourbit_alu_tb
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


module fourbit_alu_tb(

    );
    reg [3:0] a;
    reg [3:0] b;
    reg [2:0] select;
    wire [3:0] alu_out;
    wire carry_out;
    
    fourbit_alu uut(
    .a(a),
    .b(b),
    .select(select),
    .alu_out(alu_out),
    .carry_out(carry_out)
   
    );
    
    initial begin 
    a =4'b0101;
    b = 4'b0011;
    
    select = 3'b000 ;#10;
    select = 3'b001 ;#10;
    select = 3'b010 ;#10;
    select = 3'b011 ;#10;
    select = 3'b100 ;#10;
    select = 3'b101 ;#10;
    select = 3'b110 ;#10;
    select = 3'b111 ;#10;
    //it also ensures ki koi purana garbage like and or sab pehle ops isme leak na hojaye and also in cpus generally add r0 r1 posoitions pakadtay toh voh nahi hora na check karta hai and if that happens then your cpu is completely unreliable
    a = 4'b1111;  //this is the edge case coz extremes pe raknhte toh bugs aate this tests whether there is no extra carry generated na coz 15 + 0 = 15 alu_out = 15 and carry_out = 0 
    b= 4'b0000; //it also check whetehr the internal wires are of correct bit width so that baadme issue na ho that is msb lsb mein changes
    select = 3'b000; #10; // r0 r1 matlab register 0 and register 1 whoch takes place ofte in cpus
    end
endmodule
