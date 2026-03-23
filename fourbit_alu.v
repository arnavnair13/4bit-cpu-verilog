`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.01.2026 23:36:39
// Design Name: 
// Module Name: fourbit_alu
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


module fourbit_alu(
    input [3:0] a,
    input [3:0] b,
    input [2:0] select,
    output reg [3:0]alu_out ,
    output reg carry_out
    
    );
     wire [4:0]add_result ;
     wire [4:0]sub_result ;
     wire [3:0]or_result ;// coz inme kisime bhi carry ya borrow nahi hota
     wire [3:0]and_result ;
     wire [3:0]xor_result ;
     wire [3:0]xnor_result ;
     wire [3:0]passA_result ;
     wire [3:0]passB_result ;
     
     assign add_result = a + b; // coz carry wala condition ..this is for [4:0] kyu liya and neeche its for same 
     assign sub_result = a - b ; // coz borrow wala condition aayega here if carry_out=1 then no borrrow if 0 then borrow ocurred
     assign or_result = a|b; 
     assign and_result = a&b;
     assign xor_result = a^b;
     assign xnor_result = a^~b;
     assign passA_result = a;
     assign passB_result = b;
     
     always @(*) begin
      carry_out = 1'b0; // default reset condition
      case(select)
      3'b000 : begin
      alu_out = add_result[3:0]; // the lower 4 bits
      carry_out = add_result[4]; //fifth bit that is msb wala bit
      end
      3'b001 : begin
     alu_out = sub_result[3:0];
     carry_out = sub_result[4];
      end
      3'b010 :  alu_out = or_result[3:0];
      
      3'b011 :  alu_out = and_result[3:0];
        
      3'b100 : alu_out = xor_result[3:0];
     
      3'b101 : alu_out = xnor_result[3:0];
      
      3'b110 : alu_out = a;
      
      3'b111 :   alu_out = b;
   
      default :alu_out = 4'b0000;
      
      endcase
      end
      
      
      
     
     
     
    
    
endmodule
