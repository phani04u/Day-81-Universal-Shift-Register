`timescale 1ns / 1ps
module UNI_REG(
 input wire       SR_DIN,
 input wire       SL_DIN,
 input wire [3:0]   P_DIN,
 input wire [1:0]      S,
 input wire [3:0]      I,
 input wire          CLK,
 input wire          RST,
output wire [3:0]     Q

);

  wire [3:0] D_IN;
  
    MUX4  MM0 (.I({P_DIN[0], Q[1],   SR_DIN, Q[0]}), .S(S), .P(D_IN[0]));
    MUX4  MM1 (.I({P_DIN[1], Q[2],   Q[0],   Q[1]}), .S(S), .P(D_IN[1]));
    MUX4  MM2 (.I({P_DIN[2], Q[3],   Q[1],   Q[2]}), .S(S), .P(D_IN[2]));
    MUX4  MM3 (.I({P_DIN[3], SL_DIN, Q[2],   Q[3]}), .S(S), .P(D_IN[3]));




    
  
    D_F FF0 (.D(D_IN[0]), .CLK(CLK), .RST(RST), .Q(Q[0]));
    D_F FF1 (.D(D_IN[1]), .CLK(CLK), .RST(RST), .Q(Q[1]));
    D_F FF2 (.D(D_IN[2]), .CLK(CLK), .RST(RST), .Q(Q[2]));
    D_F FF3 (.D(D_IN[3]), .CLK(CLK), .RST(RST), .Q(Q[3]));


endmodule

