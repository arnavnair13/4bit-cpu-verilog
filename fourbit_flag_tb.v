`timescale 1ns / 1ps

module fourbit_flag_tb;

    // Inputs
    reg clk;
    reg reset;
    reg [3:0] alu_out;
    reg carry_in;
    reg [3:0] a;
    reg [3:0] b;

    // Outputs
    wire zero;
    wire negative;
    wire carry;
    wire overflow;

    // Instantiate DUT (Device Under Test)
    fourbit_flag uut (
        .clk(clk),
        .reset(reset),
        .alu_out(alu_out),
        .carry_in(carry_in),
        .a(a),
        .b(b),
        .zero(zero),
        .negative(negative),
        .carry(carry),
        .overflow(overflow)
    );

    // Clock generation (10 ns period)
    always #5 clk = ~clk;

    initial begin
        // Initialize
        clk = 0;
        reset = 1;
        alu_out = 0;
        carry_in = 0;
        a = 0;
        b = 0;

        #10 reset = 0;   // Release reset

        // -------- TEST 1: ZERO FLAG --------
        a = 4'b0010;    // 2
        b= 4'b1110;    // -2
        alu_out = 4'b0000;
        carry_in = 0;
        #10;

        // -------- TEST 2: NEGATIVE FLAG --------
        a= 4'b0100;    // 4
        b = 4'b1001;    // -7
        alu_out= 4'b1001;  // Negative result
        carry_in = 0;
        #10;

        // -------- TEST 3: CARRY FLAG --------
        a= 4'b1111;    // 15
        b = 4'b0001;    // 1
        alu_out = 4'b0000;
        carry_in = 1;
        #10;

        // -------- TEST 4: OVERFLOW FLAG ( + + ? - ) --------
        a = 4'b0111;    // +7
        b = 4'b0011;    // +3
        alu_out = 4'b1010;  // -6 (overflow)
        carry_in = 0;
        #10;

        // -------- TEST 5: OVERFLOW FLAG ( - - ? + ) --------
        a = 4'b1001;    // -7
        b = 4'b1000;    // -8
        alu_out = 4'b0001;  // +1 (overflow)_
         end 
         endmodule
