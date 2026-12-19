`timescale 1ns/1ps

module dadda_mac(
    input wire clk,
    input wire reset, //synchronous active high reset
    input wire start, //pulse high to run a=ab + acc_result
    input wire clear, //pulse high in idle to zero accumulator
    input wire[7:0] a,
    input wire[7:0] b,
    output reg[23:0] acc_result, //24 bit accumulated result
    output reg done   //high for 1 cycle when acc_result is updated
);

//state encoding 
localparam [1:0]
    IDLE = 2'd0;
    LOAD = 2'd1;
    COMPUTE = 2'd2;
    DONE = 2'd3;

reg[1:0] state, next_state;

//internal registers
reg[7:0] a_reg, b_reg;

//multiplier output wire
wire[15:0] multiplier_out;

//instantiate dadda
dadda u_dadda(
    .a(a_reg),
    .b(b_reg),
    .prod(multiplier_out)
)