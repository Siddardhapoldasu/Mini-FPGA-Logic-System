`timescale 1ns/1ps
module logic_gates(input wire A,B, output wire AND_OUT,OR_OUT,NOT_A_OUT,XOR_OUT);
assign AND_OUT=A&B; assign OR_OUT=A|B; assign NOT_A_OUT=~A; assign XOR_OUT=A^B;
endmodule
