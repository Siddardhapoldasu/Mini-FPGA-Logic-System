`timescale 1ns/1ps
module half_adder(input wire A,B,output wire SUM,CARRY);
assign SUM=A^B; assign CARRY=A&B;
endmodule
