module full_adder(a,b,c,sum,cout);
  input a,b,c;
  output reg sum,cout;
  always @(*) 
    begin
        sum = a ^ b;
        cout = (a & b) | (b & c) | (c & a);
    end
endmodule  
