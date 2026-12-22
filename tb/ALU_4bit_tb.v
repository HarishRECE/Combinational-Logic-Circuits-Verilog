//TESTBENCH: 4-Bit 24-Operation ALU
//DESCRPITION: Performs all 24 operations and sweeps through its output codes for given input pairs

module ALU_4bit_tb();
  reg [3:0]A;
  reg [3:0]B;
  reg [4:0]S;
  wire [7:0]Y;
  wire Z;
  ALU_4bit uut(.A(A),.B(B),.S(S),.Y(Y),.Z(Z));
  integer i;
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0,ALU_4bit_tb);
    A=4'd10;
    B=4'd3;
    for(i=0;i<24;i=i+1)begin
      S=i;
      #10;
    end
    $finish;
  end
endmodule
    
