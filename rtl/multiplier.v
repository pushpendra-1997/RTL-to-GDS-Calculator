`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/23/2026 07:04:15 PM
// Design Name: 
// Module Name: multiplier
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module multiplier(

    input  wire        clk,
    input  wire        rst,
    input  wire        start,

    input  wire signed [3:0] A,
    input  wire signed [3:0] B,

    output reg  signed [7:0] Product,
    output reg         done

);

    reg signed [4:0] acc;
    reg signed [4:0] multiplicand;
    reg signed [4:0] multiplier;
    reg prev_bit;

    reg [2:0] count;
    reg busy;

    always @(posedge clk or posedge rst)
    begin
        if (rst)
        begin
            acc <= 0;
            multiplier <= 0;
            multiplicand <= 0;
            prev_bit <= 0;
            Product <= 0;
            done <= 0;
            busy <= 0;
            count <= 0;
        end
        else
        begin

            if (start && !busy)
            begin
                acc <= 0;
                multiplier <= {B[3],B};
                multiplicand <= {A[3],A};
                prev_bit <= 0;
                count <= 4;
                busy <= 1;
                done <= 0;
            end

            else if (busy)
            begin

                case ({multiplier[0], prev_bit})

                    2'b01: acc <= acc + multiplicand;
                    2'b10: acc <= acc - multiplicand;
                    default: acc <= acc;

                endcase

                {acc, multiplier, prev_bit}
                <= {acc[4], acc, multiplier, prev_bit} >>> 1;

                count <= count - 1;

                if (count == 1)
                begin
                    Product <= {acc, multiplier[3:1]};
                    busy <= 0;
                    done <= 1;
                end

            end
            else
                done <= 0;

        end
    end


endmodule
