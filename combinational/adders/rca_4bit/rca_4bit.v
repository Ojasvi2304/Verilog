module rca(A,B,Sum,Cout);
  input [3:0] A,B;
  output [3:0] Sum;
  output Cout;
  wire c1,c2,c3;
  
  full_adder FA0(.a(A[0]),.b(B[0]),.c(1'b0),.sum(Sum[0]),.cout(c1));
  full_adder FA1(.a(A[1]),.b(B[1]),.c(c1),.sum(Sum[1]),.cout(c2));
  full_adder FA2(.a(A[2]),.b(B[2]),.c(c2),.sum(Sum[2]),.cout(c3));
  full_adder FA3(.a(A[3]),.b(B[3]),.c(c3),.sum(Sum[3]),.cout(Cout));
endmodule 
