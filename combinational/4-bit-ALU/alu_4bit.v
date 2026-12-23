module alu_4bit(A,B,Opcode,Result,Z,C,V);
    input [3:0] A,B;
    input [2:0] Opcode;
    output reg [3:0] Result;
    output reg  Z,C,V;
    reg [4:0] temp;
    always @(*)
    begin
        Result=0;
        Z=1;
        C=0;
        V=0;
        case(Opcode)
            3'b000 : 
            begin
                temp = {1'b0,A} + {1'b0,B};
                Result = temp[3:0];
                C = temp[4];
                V = (~(A[3] ^ B[3])) & (A[3] ^ Result[3]);
                if(Result != 0)
                Z=0;
            end
            3'b001 :
            begin
                temp = {1'b0,A} + {1'b0,~B} + 5'b00001;
                Result = temp[3:0];
                C = temp[4];
                V = ((A[3] ^ B[3])) & (A[3] ^ Result[3]);
                if(Result != 0)
                Z=0;
            end
            3'b010 :
            begin
                Result = A & B;
                if(Result != 0)
                Z=0;
            end
            3'b011 :
            begin
                Result = A | B;
                if(Result != 0)
                Z=0;
            end
            3'b100 :
            begin
                Result = A ^ B;
                if(Result != 0)
                Z=0;
            end
            3'b101 :
            begin
                Result = A << 1;
                C = A[3];
                if(Result != 0)
                Z=0;
            end
            3'b110 :
            begin
                Result = A >> 1;
                C = A[0];
                if(Result != 0)
                Z=0;
            end
            default :
            begin 
                Result=0;
                Z=1;
                C=0;
                V=0;
            end
        endcase
    end
endmodule
