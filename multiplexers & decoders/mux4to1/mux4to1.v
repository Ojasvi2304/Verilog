module mux4to1(in, sel, Y);
  input [3:0] in;
  input [1:0] sel;
  output reg Y;
  always@(*) 
  begin
    case(sel)
        2'b00: Y = in[0];
        2'b01: Y = in[1];
        2'b10: Y = in[2];
        2'b11: Y = in[3];
        default: Y = 1'b0;
    endcase
  end
endmodule
