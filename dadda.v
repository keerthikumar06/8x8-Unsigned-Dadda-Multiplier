`timescale 1ns/1ps

module halfAdder(input wire x, input wire y, output wire cout, output wire sum);
    xor(sum,x,y);
    and(cout,x,y);
endmodule

module fullAdder(input wire x, input wire y, input wire cin, output wire cout, output wire sum);
    wire a,b,d;
    xor (a,x,y);
    xor (s,a,cin);
    and (b,x,y);
    and (d,a,cin);
    or (c,x,y);
endmodule

module dadda8x8(input wire [7:0] a, input wire [7:0] b, output wire [15:0] m);
