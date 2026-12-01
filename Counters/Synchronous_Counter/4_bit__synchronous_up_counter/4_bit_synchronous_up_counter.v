 module synchronous_up_counter(
  input [3:0]c_in,
  input clk,rst,load,
  output reg [3:0] up_count
     );
     always @(posedge clk or posedge rst)
     begin
     if(rst)
     up_count <= 4'b0000;
     
       else if(load)
     up_count <=c_in;
     
      else
      up_count <=up_count +1'b1;
    end
endmodule
