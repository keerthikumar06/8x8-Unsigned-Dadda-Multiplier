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

//mid-range values should stress reduction tree w multiple internal carries: 0x4B and 0x9D

//edge style case: 0xFF and 0x01

//edge style case: 0xFF and 0x00

//edge style case: 0x80 and 0x80

//carry heavy case: 0xB6 and 0x7D

//carry heavy case: 0xFF and 0xFF

