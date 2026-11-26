`timescale 1ns / 1ps
module UNI_REG_TB;
reg SR_DIN,SL_DIN;
reg [3:0] P_DIN;
reg CLK,RST;
reg [1:0] S;
wire [3:0] Q;

UNI_REG UUT(
  .SR_DIN(SR_DIN),
  .SL_DIN(SL_DIN),
  .P_DIN(P_DIN),
  .S(S),
  .CLK(CLK),
  .RST(RST),
  .Q(Q)
 );


initial begin
  CLK = 1'b0;
 forever #5 CLK = ~CLK;
end

initial begin
  RST = 1'b1;
  SR_DIN = 1'b0;
  SL_DIN = 1'b0;
  P_DIN  = 4'b0000;
  S = 2'b00;
  #10;
  RST = 1'b0;
 
   S = 2'b11; P_DIN  = 4'b1011; #10; /// parallel
   S = 2'b10; SL_DIN = 1'b0; #10; /// serial left input = 0
   S = 2'b10; SL_DIN = 1'b1; #10; /// serial left input = 1
   S = 2'b00; #10; /// hold
   S = 2'b01; SR_DIN = 1'b0; #10; /// serial right input = 0
   S = 2'b01; SR_DIN = 1'b1; #10; /// serial right input = 1;
 $finish;
end

initial begin
        $monitor("Time=%0t ns | RST=%b S=%b P_DIN=%b SR_DIN=%b SL_DIN=%b | Q=%b",
                 $time, RST, S, P_DIN, SR_DIN, SL_DIN, Q);
    end
    
endmodule
