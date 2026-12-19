`timescale 1ns/1ps

module tb_mac;
    reg clk;
    reg rst;
    reg start;
    reg clear_acc;
    reg[7:0] a;
    reg[7:0] b;
    wire[23:0] acc;
    wire done;
    reg[15:0] expected;
    
    mac dut(
        .clk(clk),
        .reset(rst),
        .start(start),
        .clear_acc(clear_acc),
        .a(a),
        .b(b),
        .acc_result(acc),
        .done(done)
    );

    initial begin
    