`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
module pipo(
    input [3:0] p_in,
    input clk,rst,load,
    output reg [3:0] p_out
);

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            p_out <= 4'b0000;
        end
        else if (load) begin
            p_out <= p_in;
        end
    end

endmodule
