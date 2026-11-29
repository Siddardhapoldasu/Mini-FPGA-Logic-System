`timescale 1ns/1ps
module full_adder(input wire A,B,CIN,output wire SUM,COUT);
assign SUM=A^B^CIN; assign COUT=(A&B)|(A&CIN)|(B&CIN);
endmodule
