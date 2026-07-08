module calculator (

    input clk,
    input rst,
    input start,

    input signed [3:0] A,
    input signed [3:0] B,

    input [1:0] OP,

    output reg signed [7:0] Result,
    output reg done

);

    

    reg [1:0] op_reg;
    reg busy;



    wire signed [3:0] add_sub_result;
    wire add_sub_cout;

    adder_subtractor x1 (

        .A(A),
        .B(B),
        .SUB(op_reg == 2'b01),
        .Result(add_sub_result),
        .Cout(add_sub_cout)

    );

   

    wire signed [7:0] mult_result;
    wire mult_done;

    multiplier x2 (

        .clk(clk),
        .rst(rst),
        .start(busy && op_reg == 2'b10),
        .A(A),
        .B(B),
        .Product(mult_result),
        .done(mult_done)

    );

  

    wire signed [3:0] div_quotient;
    wire signed [3:0] div_remainder;
    wire div_done;

    divider x3 (

        .clk(clk),
        .rst(rst),
        .start(busy && op_reg == 2'b11),
        .dividend(A),
        .divisor(B),
        .quotient(div_quotient),
        .remainder(div_remainder),
        .done(div_done)

    );

  

    always @(posedge clk or posedge rst)
    begin

        if (rst)
        begin
            busy <= 0;
            done <= 0;
            Result <= 0;
            op_reg <= 0;
        end

        else
        begin

            done <= 0;

           
            if (start && !busy)
            begin
                busy <= 1;
                op_reg <= OP;

                if (OP == 2'b00 || OP == 2'b01)
                begin
                    Result <= add_sub_result;
                    done <= 1;
                    busy <= 0;
                end

            end

           
            else if (busy && op_reg == 2'b10 && mult_done)
            begin
                Result <= mult_result;
                done <= 1;
                busy <= 0;
            end

            
            else if (busy && op_reg == 2'b11 && div_done)
            begin
                Result <= div_quotient;
                done <= 1;
                busy <= 0;
            end

        end

    end

endmodule