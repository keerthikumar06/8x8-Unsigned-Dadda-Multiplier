`timescale 1ns/1ps

module halfAdder(input wire x, input wire y, output wire cout, output wire sum);
    xor(sum,x,y);
    and(cout,x,y);
endmodule