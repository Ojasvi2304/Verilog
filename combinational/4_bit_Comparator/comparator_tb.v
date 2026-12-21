module comparator_tb;
    reg [3:0] A_tb,B_tb;
    wire [2:0]out_tb;
    comparator uut(.A(A_tb),.B(B_tb),.L(out_tb[0]),.E(out_tb[1]),.G(out_tb[2]));
    integer i,j,pass,fail;
    reg [2:0]expected;
    initial 
    begin
        $dumpfile("comparator.vcd");
        $dumpvars(0, comparator_tb);
        pass=0;fail=0;
        for(i=0;i<16;++i)
        begin
            for(j=0;j<16;++j)
            begin
                A_tb=i;B_tb=j; #5;
                if(A_tb<B_tb)
                expected=3'b001;
                else if(A_tb==B_tb)
                expected=3'b010;
                else
                expected=3'b100;
                if(expected !== out_tb)
                begin
                    ++fail;
                    $display("\nFAIL %0d\nInput A  : %b\nInput B  : %b\nActual   : L=%b E=%b G=%b\nExpected : L=%b E=%b G=%b\n",fail, A_tb, B_tb, out_tb[0], out_tb[1], out_tb[2],expected[0], expected[1], expected[2]);
                end
                else
                ++pass;
            end
        end
        $display("\n\n");
        $display("Total Test Cases : %d",pass+fail);
        $display("Passed           : %d",pass);
        $display("Failed           : %d",fail);
        $display("\n\n");
        if(fail==0)
        $display("VERIFICATION SUCCESSFUL\n\n");
        else 
        $display("VERIFICATION UNSUCCESSFUL\n\n");
        $finish;
    end
endmodule
