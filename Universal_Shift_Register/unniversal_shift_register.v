    module universal_shift_register(
     input clk,rst,
     input [1:0] sel,    // mode select
     input [3:0] p_in,   //parallel input
     input sin_r,         //serial right shift(enter at msb)
     input sin_l,
     output reg[3:0] q
    );
    
    always @(posedge clk or posedge rst)begin
    if(rst)
    q<=4'b0000;
    else begin
        case(sel)
        2'b00 :q<=q;                    //hold
        2'b01 :q<= {sin_r, q[3:1]};     //shift right
        2'b10 :q<= {q[2:0], sin_l};     //shift left
        2'b11 :q<=p_in;                // load
    endcase
   end
  end
endmodule
