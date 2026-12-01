`timescale 1ns / 1ps

module synchronous_down_counter_4bit(
    input clk,rst,
    output reg [3:0] down_count
);

    always @(posedge clk or posedge rst)
    begin
        if (rst)
            down_count <= 4'b0000;
        else
            down_count <= down_count - 1'b1;
    end

endmodule
