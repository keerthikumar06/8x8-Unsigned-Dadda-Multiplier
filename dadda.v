`timescale 1ns/1ps

module half_adder(input wire x, input wire y, output wire carry, output wire sum);
    xor(sum,x,y); //sum = x^y
    and(carry,x,y); //carry = xy
endmodule //HA turns 2 bits in a column into 1 bit in the same column and 1 bit in the next left column 

module full_adder(input wire x, input wire y, input wire cin, output wire cout, output wire sum);
    wire sum1,carry1,carry2;
    xor (sum1,x,y);
    xor (s,sum1,cin);
    and (carry1);
    and (carry2,sum1,cin);
    or (cout,carry1,carry2);
endmodule //FA turns 3 bits into 1 bit in the same column and one bit in the left next column

module dadda8x8(input wire [7:0] a, input wire [7:0] b, output wire [15:0] product);
    wire p00, p01, p02, p03, p04, p05, p06, p07,
         p10, p11, p12, p13, p14, p15, p16, p17,
         p20, p21, p22, p23, p24, p25, p26, p27,
         p30, p31, p32, p33, p34, p35, p36, p37,
         p40, p41, p42, p43, p44, p45, p46, p47,
         p50, p51, p52, p53, p54, p55, p56, p57,
         p60, p61, p62, p63, p64, p65, p66, p67,
         p70, p71, p72, p73, p74, p75, p76, p77;

    //calculate Pij = a[i]b[j]
    //each partial product belongs to a column determined by sum of i and j

    //Column 0:
    and (p00, a[0], b[0]);

    //Column 1:
    and (p10, a[1], b[0]);
    and (p01, a[0], b[1]);

    //Column 2:
    and (p20, a[2], b[0]);
    and (p11, a[1], b[1]);
    and (p02, a[0], b[2]);

    //Column 3:
    and (p30, a[3], b[0]);
    and (p21, a[2], b[1]);
    and (p12, a[1], b[2]);
    and (p03, a[0], b[3]);

    //Column 4:
    and (p40, a[4], b[0]);
    and (p31, a[3], b[1]);
    and (p22, a[2], b[2]);
    and (p13, a[1], b[3]);
    and (p04, a[0], b[4]);

    //Column 5:
    and (p50, a[5], b[0]);
    and (p41, a[4], b[1]);
    and (p32, a[3], b[2]);
    and (p23, a[2], b[3]);
    and (p14, a[1], b[4]);
    and (p05, a[0], b[5]);

    //Column 6:
    and (p60, a[6], b[0]);
    and (p51, a[5], b[1]);
    and (p42, a[4], b[2]);
    and (p33, a[3], b[3]);
    and (p24, a[2], b[4]);
    and (p15, a[1], b[5]);
    and (p06, a[0], b[6]);

    //Column 7:
    and (p70, a[7], b[0]);
    and (p61, a[6], b[1]);
    and (p52, a[5], b[2]);
    and (p43, a[4], b[3]);
    and (p34, a[3], b[4]);
    and (p25, a[2], b[5]);
    and (p16, a[1], b[6]);
    and (p07, a[0], b[7]);

    //Column 8:
    and (p17, a[1], b[7]);
    and (p26, a[2], b[6]);
    and (p35, a[3], b[5]);
    and (p44, a[4], b[4]);
    and (p53, a[5], b[3]);
    and (p62, a[6], b[2]);
    and (p71, a[7], b[1]);

    //Column 9:
    and (p27, a[2], b[7]);
    and (p36, a[3], b[6]);
    and (p45, a[4], b[5]);
    and (p54, a[5], b[4]);
    and (p63, a[6], b[3]);
    and (p72, a[7], b[2]);

    //Column 10:
    and (p37, a[3], b[7]);
    and (p46, a[4], b[6]);
    and (p55, a[5], b[5]);
    and (p64, a[6], b[4]);
    and (p73, a[7], b[3]);

    //Column 11:
    and (p47, a[4], b[7]);
    and (p56, a[5], b[6]);
    and (p65, a[6], b[5]);
    and (p74, a[7], b[4]);

    //Column 12:
    and (p57, a[5], b[7]);
    and (p66, a[6], b[6]);
    and (p75, a[7], b[5]);
    
    //Column 13:
    and (p67, a[6], b[7]);
    and (p76, a[7], b[6]);

    //Column 14:
    and (p77, a[7], b[7]);

    //initialize wires for 8 half adders
    wire h1s, h1c;
    wire h2s, h2c;
    wire h3s, h3c;
    wire h4s, h4c;
    wire h5s, h5c;
    wire h6s, h6c;
    wire h7s, h7c;

    //intialize wires for 8 full adders
    wire f1s, f1c;
    wire f2s, f2c;
    wire f3s, f3c;
    wire f4s, f4c;
    wire f5s, f5c;
    wire f6s, f6c;
    wire f7s, f7c;
    wire f8s, f8c;
    wire f9s, f9c;
    wire f10s, f10c;
    wire f11s, f11c;
    wire f12s, f12c;
    wire f13s, f13c;
    wire f14s, f14c;
    wire f15s, f15c;
    wire f16s, f16c;
    wire f17s, f17c;
    wire f18s, f18c;
    wire f19s, f19c;
    wire f20s, f20c;
    wire f21s, f21c;
    wire f22s, f22c;
    wire f23s, f23c;
    wire f24s, f24c;
    wire f25s, f25c;
    wire f26s, f26c;
    wire f27s, f27c;
    wire f28s, f28c;
    wire f29s, f29c;
    wire f30s, f30c;
    wire f31s, f31c;
    wire f32s, f32c;
    wire f33s, f33c;
    wire f34s, f34c;
    wire f35s, f35c;

    //initialize carry in wires
    wire c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14;

    //squashes max height from 8 to 6
    //cols 6,7,8 have more than 6 bits
    half_adder h1 (.x(p60), .y(p51), .sum(h1s), .carry(h1c));
    full_adder f1 (.x(p70), .y(p61), .cin(p52), .sum(f1s), .cout(f1c));
    half_adder h2 (.x(p43), .y(p34), .sum(h2s), .carry(h2c));
    full_adder f2 (.x(p71), .y(p62), .cin(p53), .sum(f2s), .cout(f2c)); 
    half_adder h3 (.x(p44), .y(p35), .sum(h3s), .carry(h3c));
    full_adder f3 (.x(p72), .y(p63), .cin(p54), .sum(f3s), .cout(f3c)); 

    //squashes max height from 6 to 4
    half_adder h4 (.x(p40), .y(p31), .sum(h4s), .carry(h4c));
    full_adder f4 (.x(p50), .y(p41), .cin(p32), .sum(f4s), .cout(f4c));
    half_adder h5 (.x(p23), .y(p14), .sum(h5s), .carry(h5c));
    full_adder f5 (.x(p42), .y(p33), .cin(p24), .sum(f5s), .cout(f5c)); 
    full_adder f6 (.x(p15), .y(p06), .cin(h1s), .sum(f6s), .cout(f6c)); 
    full_adder f7 (.x(p25), .y(p16), .cin(p07), .sum(f7s), .cout(f7c));
    full_adder f8 (.x(f1s), .y(h2s), .cin(h1c), .sum(f8s), .cout(f8c)); 
    full_adder f9 (.x(p26), .y(p17), .cin(h3s), .sum(f9s), .cout(f9c)); 
    full_adder f10 (.x(f2s), .y(f1c), .cin(h2c), .sum(f10s), .cout(f10c)); 
    full_adder f11 (.x(p45), .y(p36), .cin(p27), .sum(f11s), .cout(f11c)); 
    full_adder f12 (.x(f2c), .y(h3c), .cin(f3s), .sum(f12s), .cout(f12c));
    full_adder f13 (.x(p73), .y(p64), .cin(p55), .sum(f13s), .cout(f13c)); 
    full_adder f14 (.x(p46), .y(p37), .cin(f3c), .sum(f14s), .cout(f14c)); 
    full_adder f15 (.x(p74), .y(p65), .cin(p56), .sum(f15s), .cout(f15c)); 

    //squashes max height from 4 to 3
    half_adder h6 (.x(p30), .y(p21), .sum(65s), .carry(h6c));
    full_adder f16 (.x(p22), .y(p13), .cin(p04), .sum(f16s), .cout(f16c)); 
    full_adder f17 (.x(p05), .y(f4s), .cin(h5s), .sum(f17s), .cout(f17c));
    full_adder f18 (.x(f6s), .y(f5s), .cin(f4c), .sum(f18s), .cout(f18c)); 
    full_adder f19 (.x(f8s), .y(f7s), .cin(f5c), .sum(f19s), .cout(f19c)); 
    full_adder f20 (.x(f10s), .y(f9s), .cin(f7c), .sum(f20s), .cout(f20c)); 
    full_adder f21 (.x(f11s), .y(f12s), .cin(f9c), .sum(f21s), .cout(f21c)); 
    full_adder f22 (.x(f14s), .y(f13s), .cin(f11c), .sum(f22s), .cout(f22c));
    full_adder f23 (.x(f15s), .y(f13c), .cin(f14c), .sum(f23s), .cout(f23c)); 
    full_adder f24 (.x(p75), .y(p66), .cin(p57), .sum(f24s), .cout(f24c)); 

    //squashes height from 3 to 2
    half_adder h7 (.x(p20), .y(p11), .sum(h7s), .carry(h7c));
    full_adder f25 (.x(h6s), .y(p12), .cin(p03), .sum(f25s), .cout(f25c)); 
    full_adder f26 (.x(f16s), .y(h4s), .cin(h6c), .sum(f26s), .cout(f26c)); 
    full_adder f27 (.x(f17s), .y(f16c), .cin(h4c), .sum(f27s), .cout(f27c));
    full_adder f28 (.x(f18s), .y(f17c), .cin(h5c), .sum(f28s), .cout(f28c)); 
    full_adder f29 (.x(f19s), .y(f6c), .cin(f18c), .sum(f29s), .cout(f29c)); 
    full_adder f30 (.x(f20s), .y(f19c), .cin(f8c), .sum(f30s), .cout(f30c)); 
    full_adder f31 (.x(f21s), .y(f10c), .cin(f20c), .sum(f31s), .cout(f31c)); 
    full_adder f32 (.x(f22s), .y(f12c), .cin(f21c), .sum(f32s), .cout(f32c));
    full_adder f33 (.x(f23s), .y(f22c), .cin(p47), .sum(f33s), .cout(f33c)); 
    full_adder f34 (.x(f24s), .y(f23c), .cin(f15c), .sum(f34s), .cout(f34c)); 
    full_adder f35 (.x(f24c), .y(p76), .cin(p67), .sum(f35s), .cout(f35c)); 

    assign prod[0] = p00;

    //final result
    half_adder h8 (.x(p10), .y(p01), .sum(prod[1]), .carry(c1));
    full_adder f36 (.x(h7s), .y(p02), .cin(c1), .sum(prod[2]), .cout(c2)); 
    full_adder f37 (.x(f25s), .y(h7c), .cin(c2), .sum(prod[3]), .cout(c3));
    full_adder f38 (.x(f26s), .y(f25c), .cin(c3), .sum(prod[4]), .cout(c4)); 
    full_adder f39 (.x(f27s), .y(f26c), .cin(c4), .sum(prod[5]), .cout(c5)); 
    full_adder f40 (.x(f28s), .y(f27c), .cin(c5), .sum(prod[6]), .cout(c6)); 
    full_adder f41 (.x(f29s), .y(f28c), .cin(c6), .sum(prod[7]), .cout(c7)); 
    full_adder f42 (.x(f30s), .y(f29c), .cin(c7), .sum(prod[8]), .cout(c8));
    full_adder f43 (.x(f31s), .y(f30c), .cin(c8), .sum(prod[9]), .cout(c9)); 
    full_adder f44 (.x(f32s), .y(f31c), .cin(c9), .sum(prod[10]), .cout(c10)); 
    full_adder f45 (.x(f33s), .y(f32c), .cin(c10), .sum(prod[11]), .cout(c11)); 
    full_adder f46 (.x(f34s), .y(f33c), .cin(c11), .sum(prod[12]), .cout(c12)); 
    full_adder f47 (.x(f35s), .y(f34c), .cin(c12), .sum(prod[13]), .cout(c13));
    full_adder f48 (.x(p77), .y(f35c), .cin(c13), .sum(prod[14]), .cout(c14)); 
    
    assign prod[15] = c14; //final leftover carry

endmodule


