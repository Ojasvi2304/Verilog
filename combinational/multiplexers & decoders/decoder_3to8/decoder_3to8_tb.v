module decoder_3to8_tb;
    reg [2:0] in_tb;
    wire [7:0] out_tb;
    decoder_3to8 uut(.in(in_tb),.out(out_tb));
    integer i,pass,fail;
    reg [7:0] expected;
    initial 
    begin
        $dumpfile("decoder.vcd");
        $dumpvars(0, decoder_3to8_tb);
        pass=0;
        fail=0;
        for(i=0;i<8;++i)
        begin
            in_tb=i;
            #10;
            expected = 8'b00000001 << i;
            if(expected !== out_tb)
            begin
                $display("Fail: Input=%b | Actual Output=%b | Expected Output=%b",in_tb, out_tb, expected);
                ++fail;
            end
            else
            begin
                $display("Pass: Input=%b | Actual Output=%b | Expected Output=%b",in_tb, out_tb, expected);
                ++pass;
            end
        end
        $display("Total Test Cases : %d",pass+fail);
        $display("Passed           : %d",pass);
        $display("Failed           : %d",fail);
        if (fail == 0)
        $display("RESULT: ALL TESTS PASSED");
        else
        $display("RESULT: TESTS FAILED");
        $finish;
    end
endmodule
