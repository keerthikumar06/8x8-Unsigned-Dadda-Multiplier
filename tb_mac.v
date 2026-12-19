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
    reg[23:0] expected;
    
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

    //10ns period (100MHz clk)
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        rst = 1; start = 0; clear_acc = 0; a = 0; b = 0;
        repeat(2) @(posedge clk);
        rst = 0;

        //run mac1: 3*4 
        //expected = 12
        @(negedge clk);
        a = 8'd3; b = 8'd4; start = 1;
        expected = a*b;
        @(negedge clk);
        start = 0;
        wait(done == 1'b1);

        //run mac2: mac1 sum + (10*5) 
        //expected should be 62
        @(negedge clk);
        a = 8'd10; b = 8'd5; start = 1;
        @(negedge clk);
        start = 0;
        wait(done == 1'b1);

        //run mac3: mac2 sum + (20*2) 
        //expected should be 102
        @(negedge clk);
        a = 8'd20; b = 8'd2; start = 1;
        @(negedge clk);
        start = 0;
        wait(done == 1'b1);

        //test clear_acc
        @(negedge clk);
        clear_acc = 1;
        @(negedge clk);
        clear_acc = 0;
        @(posedge clk);
    end
endmodule
