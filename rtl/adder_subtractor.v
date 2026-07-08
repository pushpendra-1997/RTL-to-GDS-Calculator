`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/23/2026 07:16:36 PM
// Design Name: 
// Module Name: adder_subtractor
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


module adder_subtractor (

    input  wire [3:0] A,
    input  wire [3:0] B,
    input  wire       SUB,   // 0 add, 1 subtract

    output wire [3:0] Result,
    output wire       Cout

);

    wire [3:0] B_eff;

    assign B_eff = B ^ {4{SUB}};

    brentkong_adder x1 (

        .A(A),
        .B(B_eff),
        .Cin(SUB),
        .Sum(Result),
        .Cout(Cout)

    );

endmodule
