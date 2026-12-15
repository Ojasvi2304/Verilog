module mux4to1_tb;
  reg [3:0] in_tb;
  reg [1:0] sel_tb;
  wire Y_tb;
  mux4to1 uut (.in(in_tb),.sel(sel_tb),.Y(Y_tb));
  reg expected;
  integer i, j, passed, failed;
    initial 
    begin
      passed=0; 
      failed=0;
      for(i=0; i<16; ++i)
      begin
        for(j=0; j<4; ++j)
        begin
          in_tb=i;
          sel_tb=j;
          #10;
          expected = in_tb[sel_tb];
          if(Y_tb !== expected)
          begin
            ++failed;
            $display("Fail: in=%b sel=%b actual=%b expected=%b", in_tb, sel_tb, Y_tb, expected);
          end
          else
          begin
            ++passed;
            $display("Pass: in=%b sel=%b", in_tb, sel_tb);
          end
        end
      end
      $display("Total Tests = %d", passed+failed);
      $display("Passed      = %d", passed);
      $display("Failed      = %d", failed);
      $finish;
    end
endmodule
