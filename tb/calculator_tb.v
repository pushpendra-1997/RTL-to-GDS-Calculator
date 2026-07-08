`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/23/2026 07:46:40 PM
// Design Name: 
// Module Name: calculator_tb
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


`timescale 1ns/1ps

module calculator_tb;

    //-----------------------------------------
    // DUT signals
    //-----------------------------------------

    reg clk;
    reg rst;
    reg start;

    reg signed [3:0] A;
    reg signed [3:0] B;

    reg [1:0] OP;

    wire signed [7:0] Result;
    wire done;

    //-----------------------------------------
    // Instantiate DUT
    //-----------------------------------------

    calculator dut (

        .clk(clk),
        .rst(rst),
        .start(start),
        .A(A),
        .B(B),
        .OP(OP),
        .Result(Result),
        .done(done)

    );

    //-----------------------------------------
    // Clock generation
    //-----------------------------------------

    initial
    begin
        clk = 0;
        forever #5 clk = ~clk;   // 10ns clock period (100 MHz)
    end


    //-----------------------------------------
    // Task to perform operation
    //-----------------------------------------

    task perform_operation;

        input signed [3:0] inA;
        input signed [3:0] inB;
        input [1:0] operation;

        begin

            @(posedge clk);

            A = inA;
            B = inB;
            OP = operation;
            start = 1;

            @(posedge clk);

            start = 0;

            // Wait for done
            wait(done == 1);

            @(posedge clk);

            $display("Time=%0t OP=%b A=%0d B=%0d Result=%0d",
                     $time, operation, inA, inB, Result);

        end

    endtask


    //-----------------------------------------
    // Test sequence
    //-----------------------------------------

    initial
    begin

        //-------------------------------------
        // Initialize
        //-------------------------------------

        rst = 1;
        start = 0;
        A = 0;
        B = 0;
        OP = 0;

        #20;
        rst = 0;

        //-------------------------------------
        // ADDITION tests
        //-------------------------------------

        $display("\n---- ADDITION TESTS ----");

        perform_operation(3, 2, 2'b00);
        perform_operation(-4, 3, 2'b00);
        perform_operation(-3, -2, 2'b00);


        //-------------------------------------
        // SUBTRACTION tests
        //-------------------------------------

        $display("\n---- SUBTRACTION TESTS ----");

        perform_operation(7, 2, 2'b01);
        perform_operation(-3, 2, 2'b01);
        perform_operation(-4, -2, 2'b01);


        //-------------------------------------
        // MULTIPLICATION tests
        //-------------------------------------

        $display("\n---- MULTIPLICATION TESTS ----");

        perform_operation(3, 2, 2'b10);
        perform_operation(-3, 2, 2'b10);
        perform_operation(-4, -2, 2'b10);


        //-------------------------------------
        // DIVISION tests
        //-------------------------------------

        $display("\n---- DIVISION TESTS ----");

        perform_operation(6, 2, 2'b11);
        perform_operation(-6, 2, 2'b11);
        perform_operation(-8, -2, 2'b11);


        //-------------------------------------
        // Finish simulation
        //-------------------------------------

        #50;
        $display("\nSimulation Finished Successfully");
        $finish;

    end

endmodule