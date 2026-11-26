`timescale 1ns / 1ps
module MUX4(
    input wire [3:0] I,
    input wire [1:0] S,
    output wire P
);

  assign P = I[S];
endmodule
