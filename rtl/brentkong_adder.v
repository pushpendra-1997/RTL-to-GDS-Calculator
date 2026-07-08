`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/23/2026 07:25:02 PM
// Design Name: 
// Module Name: brentkong_adder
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


module brentkong_adder (

    input  wire [3:0] A,
    input  wire [3:0] B,
    input  wire       Cin,

    output wire [3:0] Sum,
    output wire       Cout

);

    
    wire [3:0] G, P;

    assign G = A & B;
    assign P = A ^ B;

    
    wire G1_0, P1_0;
    wire G3_2, P3_2;
    wire G2_0, P2_0;

    
    assign G1_0 = G[1] | (P[1] & G[0]);
    assign P1_0 = P[1] & P[0];

    assign G3_2 = G[3] | (P[3] & G[2]);
    assign P3_2 = P[3] & P[2];

    
    assign G2_0 = G[2] | (P[2] & G1_0);
    assign P2_0 = P[2] & P1_0;

   
    wire C1, C2, C3;

    assign C1 = G[0] | (P[0] & Cin);
    assign C2 = G1_0 | (P1_0 & Cin);
    assign C3 = G2_0 | (P2_0 & Cin);

    assign Cout = G3_2 | (P3_2 & C2);

    
    assign Sum[0] = P[0] ^ Cin;
    assign Sum[1] = P[1] ^ C1;
    assign Sum[2] = P[2] ^ C2;
    assign Sum[3] = P[3] ^ C3;

endmodule