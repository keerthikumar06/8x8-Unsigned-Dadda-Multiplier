`timescale 1ns/1ps

module tb_dadda;

    reg[7:0] a;
    reg[7:0] b;
    wire[15:0] prod;
    reg[15:0] expected;
    
    dadda dut(
        .a(a),
        .b(b),
        .prod(prod)
    );

    initial begin

//very basic correctness with non trivial operands: 0x07 and 0x15
    a = 8'h07; b = 8'h15; #10;
    expected = a*b;

//mid-range values should stress reduction tree w multiple internal carries: 0x4B and 0x9D
    a = 8'h4B; b = 8'h9D; #10;
    expected = a*b;

//edge style case: 0xFF and 0x01
    a = 8'hFF; b = 8'h01; #10;
    expected = a*b;

//edge style case: 0xFF and 0x00
    a = 8'hFF; b = 8'h00; #10;
    expected = a*b; 

//edge style case: 0x80 and 0x80
    a = 8'h80; b = 8'h80; #10;
    expected = a*b;

//carry heavy case: 0xB6 and 0x7D
    a = 8'hB6; b = 8'h7D; #10;
    expected = a*b;

//carry heavy case: 0xFF and 0xFF
    a = 8'hFF; b = 8'hFF; #10;
    expected = a*b; 

