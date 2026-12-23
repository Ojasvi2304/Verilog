module alu_4bit_tb;
    reg [3:0] A_tb, B_tb;
    reg [2:0] Opcode_tb;
    wire [3:0] Result_tb;
    wire Z_tb, C_tb, V_tb;
    alu_4bit uut(.A(A_tb),.B(B_tb),.Opcode(Opcode_tb),.Result(Result_tb),.Z(Z_tb),.C(C_tb),.V(V_tb));
    integer i,j,k,pass,fail;
    reg [3:0] exp_Result;
    reg exp_Z, exp_C, exp_V;
    reg [4:0] temp_tb;
    initial
    begin
        pass = 0;
        fail = 0;
        $dumpfile("alu_4bit.vcd");
        $dumpvars(0, alu_4bit_tb);
        for(i=0;i<8;++i)
        begin
            for(j=0;j<16;++j)
            begin
                for(k=0;k<16;++k)
                begin
                    Opcode_tb=i;
                    A_tb=j;
                    B_tb=k;
                    #1;
                    exp_Result = 0;
                    exp_Z = 1;
                    exp_C = 0;
                    exp_V = 0;
                    case(Opcode_tb)
                        3'b000:
                        begin
                            temp_tb = {1'b0,A_tb} + {1'b0,B_tb};
                            exp_Result = temp_tb[3:0];
                            exp_C = temp_tb[4];
                            exp_V = (~(A_tb[3] ^ B_tb[3])) & (A_tb[3] ^ exp_Result[3]);
                            if(exp_Result != 0)
                                exp_Z=0;
                            if(exp_Result !== Result_tb || exp_Z !== Z_tb || exp_C !== C_tb || exp_V !== V_tb)
                            begin
                                ++fail;
                                $display("Fail %0d | Opcode=%b | A=%b B=%b | Actual: Result=%b Z=%b C=%b V=%b | Expected: Result=%b Z=%b C=%b V=%b",fail,Opcode_tb,A_tb,B_tb,Result_tb,Z_tb,C_tb,V_tb,exp_Result,exp_Z,exp_C,exp_V);
                            end
                            else
                                ++pass;
                        end
                        3'b001:
                        begin
                            temp_tb = {1'b0,A_tb} + {1'b0,~B_tb} + 5'b00001;
                            exp_Result = temp_tb[3:0];
                            exp_C = temp_tb[4];
                            exp_V = (A_tb[3] ^ B_tb[3]) & (A_tb[3] ^ exp_Result[3]);
                            if(exp_Result != 0)
                                exp_Z=0;
                            if(exp_Result !== Result_tb || exp_Z !== Z_tb || exp_C !== C_tb || exp_V !== V_tb)
                            begin
                                ++fail;
                                $display("Fail %0d | Opcode=%b | A=%b B=%b | Actual: Result=%b Z=%b C=%b V=%b | Expected: Result=%b Z=%b C=%b V=%b",fail,Opcode_tb,A_tb,B_tb,Result_tb,Z_tb,C_tb,V_tb,exp_Result,exp_Z,exp_C,exp_V);
                            end
                            else
                                ++pass;
                        end
                        3'b010:
                        begin
                            exp_Result = A_tb & B_tb;
                            if(exp_Result != 0)
                                exp_Z=0;
                            if(exp_Result !== Result_tb || exp_Z !== Z_tb || exp_C !== C_tb || exp_V !== V_tb)
                            begin
                                ++fail;
                                $display("Fail %0d | Opcode=%b | A=%b B=%b | Actual: Result=%b Z=%b C=%b V=%b | Expected: Result=%b Z=%b C=%b V=%b",fail,Opcode_tb,A_tb,B_tb,Result_tb,Z_tb,C_tb,V_tb,exp_Result,exp_Z,exp_C,exp_V);
                            end
                            else
                                ++pass;
                        end
                        3'b011:
                        begin
                            exp_Result = A_tb | B_tb;
                            if(exp_Result != 0)
                                exp_Z=0;
                            if(exp_Result !== Result_tb || exp_Z !== Z_tb || exp_C !== C_tb || exp_V !== V_tb)
                            begin
                                ++fail;
                                $display("Fail %0d | Opcode=%b | A=%b B=%b | Actual: Result=%b Z=%b C=%b V=%b | Expected: Result=%b Z=%b C=%b V=%b",fail,Opcode_tb,A_tb,B_tb,Result_tb,Z_tb,C_tb,V_tb,exp_Result,exp_Z,exp_C,exp_V);
                            end
                            else
                                ++pass;
                        end
                        3'b100:
                        begin
                            exp_Result = A_tb ^ B_tb;
                            if(exp_Result != 0)
                                exp_Z=0;
                            if(exp_Result !== Result_tb || exp_Z !== Z_tb || exp_C !== C_tb || exp_V !== V_tb)
                            begin
                                ++fail;
                                $display("Fail %0d | Opcode=%b | A=%b B=%b | Actual: Result=%b Z=%b C=%b V=%b | Expected: Result=%b Z=%b C=%b V=%b",fail,Opcode_tb,A_tb,B_tb,Result_tb,Z_tb,C_tb,V_tb,exp_Result,exp_Z,exp_C,exp_V);
                            end
                            else
                                ++pass;
                        end
                        3'b101:
                        begin
                            exp_Result = A_tb << 1;
                            exp_C = A_tb[3];
                            if(exp_Result != 0)
                                exp_Z=0;
                            if(exp_Result !== Result_tb || exp_Z !== Z_tb || exp_C !== C_tb || exp_V !== V_tb)
                            begin
                                ++fail;
                                $display("Fail %0d | Opcode=%b | A=%b B=%b | Actual: Result=%b Z=%b C=%b V=%b | Expected: Result=%b Z=%b C=%b V=%b",fail,Opcode_tb,A_tb,B_tb,Result_tb,Z_tb,C_tb,V_tb,exp_Result,exp_Z,exp_C,exp_V);
                            end
                            else
                                ++pass;
                        end
                        3'b110:
                        begin
                            exp_Result = A_tb >> 1;
                            exp_C = A_tb[0];
                            if(exp_Result != 0)
                                exp_Z=0;
                            if(exp_Result !== Result_tb || exp_Z !== Z_tb || exp_C !== C_tb || exp_V !== V_tb)
                            begin
                                ++fail;
                                $display("Fail %0d | Opcode=%b | A=%b B=%b | Actual: Result=%b Z=%b C=%b V=%b | Expected: Result=%b Z=%b C=%b V=%b",fail,Opcode_tb,A_tb,B_tb,Result_tb,Z_tb,C_tb,V_tb,exp_Result,exp_Z,exp_C,exp_V);
                            end
                            else
                                ++pass;
                        end
                        default:
                        begin
                            exp_Result=0;
                            exp_Z=1;
                            exp_C=0;
                            exp_V=0;
                            if(exp_Result !== Result_tb || exp_Z !== Z_tb || exp_C !== C_tb || exp_V !== V_tb)
                            begin
                                ++fail;
                                $display("Fail %0d | Opcode=%b | A=%b B=%b | Actual: Result=%b Z=%b C=%b V=%b | Expected: Result=%b Z=%b C=%b V=%b",fail,Opcode_tb,A_tb,B_tb,Result_tb,Z_tb,C_tb,V_tb,exp_Result,exp_Z,exp_C,exp_V);
                            end
                            else
                                ++pass;
                        end
                    endcase
                end
            end
        end
        $display("\n\n");
        $display("Total Test Cases : %d",pass+fail);
        $display("Passed           : %d",pass);
        $display("Failed           : %d",fail);
        $finish;
    end
endmodule
