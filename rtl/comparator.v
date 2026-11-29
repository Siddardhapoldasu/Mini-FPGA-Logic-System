`timescale 1ns/1ps
module comparator(input wire [3:0] A,B,output wire GREATER,EQUAL,LESS);
assign GREATER=(A>B); assign EQUAL=(A==B); assign LESS=(A<B);
endmodule
