//MODULE: 4-bit ALU
//DESCRPITION: Performs 24 arithmetic,logical and bitwise operations on two 4-bit inputs

module ALU_4bit(input [3:0] A,input [3:0] B,input [4:0] S,output reg [7:0] Y,output Z);
  integer i;
  always@(*) begin
    case(S)
      5'd0 : Y=A+B;
      5'd1 : Y=A-B;
      5'd2 : Y=A+1;
      5'd3 : Y=A-1;
      5'd4 : Y=A*B;
      5'd5 : Y=A;
      5'd6 : Y=B;
      5'd7 : Y=A&B;
      5'd8 : Y=A|B;
      5'd9 : Y=A^B;
      5'd10 :Y=~A;
      5'd11 :Y=~B;
      5'd12 :Y=~(A&B);
      5'd13 :Y=~(A|B);
      5'd14 :Y=~(A^B);
      5'd15 :Y=A*2;
      5'd16 :Y=A/2;
      5'd17 :
        begin
          Y=0;
          Y[3]=A[0];
          for(i=0;i<3;i=i+1)begin
            Y[i]=A[i+1];
          end
        end
      5'd18 :
        begin
          Y=0;
          Y[0]=A[3];
          for(i=3;i>0;i=i-1)begin
            Y[i]=A[i-1];
          end
        end
      5'd19 :Y=(A==B)? 1:0;
      5'd20 :Y=(A>B)? 1:0;
      5'd21 :Y=(A<B)? 1:0;
      5'd22 :Y=0;
      5'd23 :Y=31;
      default:
        begin
          if(S>23 && S<32)
            Y=0;
        end
    endcase
  end
  assign Z=(Y==0);
endmodule
