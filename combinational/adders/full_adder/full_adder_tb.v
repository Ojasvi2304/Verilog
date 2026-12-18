module full_adder_tb;
  reg a,b,c;
  wire sum,cout;
  reg expected_sum,expected_cout;
  full_adder uut(a,b,c,sum,cout);
  initial 
  begin
    $monitor($time,"a=%b b=%b c=%b sum=%b cout=%b",a,b,c,sum,cout);
    $dumpfile("full_adder_tb.vcd");
    $dumpvars(0,full_adder_tb);
    //Test 1
    #5 a=0;b=0;c=0;
    expected_sum = 0; expected_cout = 0;
    #1
    if(sum == expected_sum && cout == expected_cout)
      $display("Pass");
    else
      $display("Fail");
    //Test 2  
    #5 a=0;b=0;c=1;
    expected_sum = 1; expected_cout = 0;
    #1
    if(sum == expected_sum && cout == expected_cout)
      $display("Pass");
    else
      $display("Fail");
    //Test 3
    #5 a=0;b=1;c=0;
    expected_sum = 1; expected_cout = 0;
    #1
    if(sum == expected_sum && cout == expected_cout)
      $display("Pass");
    else
      $display("Fail");
    //Test 4
    #5 a=0;b=1;c=1;
    expected_sum = 0; expected_cout = 1;
    #1
    if(sum == expected_sum && cout == expected_cout)
      $display("Pass");
    else
      $display("Fail");
    //Test 5
    #5 a=1;b=0;c=0;
    expected_sum = 1; expected_cout = 0;
    #1
    if(sum == expected_sum && cout == expected_cout)
      $display("Pass");
    else
      $display("Fail");
    //Test 6
    #5 a=1;b=0;c=1;
    expected_sum = 0; expected_cout = 1;
    #1
    if(sum == expected_sum && cout == expected_cout)
      $display("Pass");
    else
      $display("Fail");
    //Test 7
    #5 a=1;b=1;c=0; 
    expected_sum = 0; expected_cout = 1;
    #1
    if(sum == expected_sum && cout == expected_cout)
      $display("Pass");
    else
      $display("Fail");
    //Test 8
    #5 a=1;b=1;c=1;
    expected_sum = 1; expected_cout = 1;
    #1
    if(sum == expected_sum && cout == expected_cout)
      $display("Pass");
    else
      $display("Fail");
    #5 $finish;        
  end
endmodule 
