`timescale 1ns/1ps

module dadda_mac(
    input wire clk,
    input wire reset, //synchronous active high reset
    input wire start, //pulse high to run a=ab + acc_result
    input wire clear_acc, //pulse high in idle to zero accumulator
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
    );

    //state register
    always @(posedge clk) begin
        if(reset)
            state <= IDLE;
        else 
            state <= next_state;
    end

    //next state logic
    always @(*) begin
        next_state = state;
        case(state)
            IDLE: begin
                if (start)
                    next_state = LOAD;
                end
            LOAD: begin
                next_state = COMPUTE;
            end
            COMPUTE: begin
                next_state = DONE;
            end
            DONE: begin
                next_state = IDLE;
            end
            default: next_state = IDLE;
        endcase
    end

    //datapath & output logic
    always @(posedge clk) begin
        if(rst) begin
            a_reg <= 8'd0;
            b_reg <= 8'd0;
            acc_result <= 24'd0;
            done <= 1'b0;
        end else begin
            done <= 1'b0;

            case (state)
                IDLE: begin
                    if(clear_acc)
                        acc_result <= 24'd0;
                    end
                LOAD: begin
                    a_reg <= a;
                    b_reg <= b;
                end
                COMPUTE: begin
                    //zero extend 16 bit product to 24 bits and accumulate
                    acc_result <= acc_result + {8'd0, multiplier_out};
                end
                DONE: begin 
                    done <= 1'b1;
                end
            endcase
        end
    end
endmodule