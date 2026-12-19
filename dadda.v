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
    wire P00, P01, P02, P03, P04, P05, P06, P07,
         P10, P11, P12, P13, P14, P15, P16, P17,
         P20, P21, P22, P23, P24, P25, P26, P27,
         P30, P31, P32, P33, P34, P35, P36, P37,
         P40, P41, P42, P43, P44, P45, P46, P47,
         P50, P51, P52, P53, P54, P55, P56, P57,
         P60, P61, P62, P63, P64, P65, P66, P67,
         P70, P71, P72, P73, P74, P75, P76, P77;

    //calculate Pij = a[i]b[j]
    //each partial product belongs to a column determined by sum of i and j

    //Column 0:
    and (P00, a[0], b[0]);

    //Column 1:
    and (P10, a[1], b[0]);
    and (P01, a[0], b[1]);

    //Column 2:
    and (P20, a[2], b[0]);
    and (P11, a[1], b[1]);
    and (P02, a[0], b[2]);

    //Column 3:
    and (P30, a[3], b[0]);
    and (P21, a[2], b[1]);
    and (P12, a[1], b[2]);
    and (P03, a[0], b[3]);

    //Column 4:
    and (P40, a[4], b[0]);
    and (P31, a[3], b[1]);
    and (P22, a[2], b[2]);
    and (P13, a[1], b[3]);
    and (P04, a[0], b[4]);

    //Column 5:
    and (P50, a[5], b[0]);
    and (P41, a[4], b[1]);
    and (P32, a[3], b[2]);
    and (P23, a[2], b[3]);
    and (P14, a[1], b[4]);
    and (P05, a[0], b[5]);

    //Column 6:
    and (P60, a[6], b[0]);
    and (P51, a[5], b[1]);
    and (P42, a[4], b[2]);
    and (P33, a[3], b[3]);
    and (P24, a[2], b[4]);
    and (P15, a[1], b[5]);
    and (P06, a[0], b[6]);

    //Column 7:
    and (P70, a[7], b[0]);
    and (P61, a[6], b[1]);
    and (P52, a[5], b[2]);
    and (P43, a[4], b[3]);
    and (P34, a[3], b[4]);
    and (P25, a[2], b[5]);
    and (P16, a[1], b[6]);
    and (P07, a[0], b[7]);

    //Column 8:
    and (P17, a[1], b[7]);
    and (P26, a[2], b[6]);
    and (P35, a[3], b[5]);
    and (P44, a[4], b[4]);
    and (P53, a[5], b[3]);
    and (P62, a[6], b[2]);
    and (P71, a[7], b[1]);

    //Column 9:
    and (P27, a[2], b[7]);
    and (P36, a[3], b[6]);
    and (P45, a[4], b[5]);
    and (P54, a[5], b[4]);
    and (P63, a[6], b[3]);
    and (P72, a[7], b[2]);

    //Column 10:
    and (P37, a[3], b[7]);
    and (P46, a[4], b[6]);
    and (P55, a[5], b[5]);
    and (P64, a[6], b[4]);
    and (P73, a[7], b[3]);

    //Column 11:
    and (P47, a[4], b[7]);
    and (P56, a[5], b[6]);
    and (P65, a[6], b[5]);
    and (P74, a[7], b[4]);

    //Column 12:
    and (P57, a[5], b[7]);
    and (P66, a[6], b[6]);
    and (P75, a[7], b[5]);
    
    //Column 13:
    and (P67, a[6], b[7]);
    and (P76, a[7], b[6]);

    //Column 14:
    and (P77, a[7], b[7]);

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


    HA H1 (.x(P60), .y(P51), .sum(h1s), .carry(h1c));
    
