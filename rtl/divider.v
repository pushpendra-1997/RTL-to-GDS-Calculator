`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/23/2026 07:07:01 PM
// Design Name: 
// Module Name: divider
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


module divider (

    input wire clk,
    input wire rst,
    input wire start,

    input signed [3:0] dividend,
    input signed [3:0] divisor,

    output reg signed [3:0] quotient,
    output reg signed [3:0] remainder,
    output reg done

);

    reg signed [4:0] A;
    reg signed [3:0] Q;
    reg signed [3:0] M;

    reg [2:0] count;
    reg busy;

    always @(posedge clk or posedge rst)
    begin

        if (rst)
        begin
            A <= 0;
            Q <= 0;
            M <= 0;
            quotient <= 0;
            remainder <= 0;
            busy <= 0;
            done <= 0;
            count <= 0;
        end

        else
        begin

            if (start && !busy)
            begin
                A <= 0;
                Q <= dividend;
                M <= divisor;
                count <= 4;
                busy <= 1;
                done <= 0;
            end

            else if (busy)
            begin

                {A,Q} <= {A[3:0],Q,1'b0};

                if (A[4] == 0)
                    A <= A - M;
                else
                    A <= A + M;

                if (A[4] == 0)
                    Q[0] <= 1;
                else
                    Q[0] <= 0;

                count <= count - 1;

                if (count == 1)
                begin
                    quotient <= Q;

                    if (A[4])
                        remainder <= A + M;
                    else
                        remainder <= A;

                    busy <= 0;
                    done <= 1;
                end

            end
            else
                done <= 0;

        end

    end

endmodule