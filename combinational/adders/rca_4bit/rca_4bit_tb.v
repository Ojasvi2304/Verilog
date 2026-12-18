module rca_4bit_tb;
  reg [3:0] A_tb, B_tb;
  wire [3:0] Sum_tb;
  wire Cout_tb;
  reg [4:0] expected;
  integer i, j, errors;
  rca uut(.A(A_tb),.B(B_tb),.Sum(Sum_tb),.Cout(Cout_tb));
  initial
  begin
    errors = 0;
    for(i = 0; i < 16; ++i)
    begin
      for(j = 0; j < 16; ++j)
      begin
        A_tb = i;
        B_tb = j;
        #5;
        expected = A_tb + B_tb;
        if({Cout_tb, Sum_tb} !== expected)
        begin
          $display("FAIL: A=%b B=%b Expected=%b Got=%b",
                   A_tb, B_tb, expected, {Cout_tb, Sum_tb});
          errors = errors + 1;
        end
      end
    end
    if(errors == 0)
      $display("ALL 256 TESTS PASSED!");
    else
      $display("FAILED: %d errors", errors);
    $finish;
  end
endmodule
