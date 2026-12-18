`timescale 1ns/1ps

module halfAdder(input wire x, input wire y, output wire c, output wire s);
    xor(s,x,y);
    and(c,x,y);
endmodule