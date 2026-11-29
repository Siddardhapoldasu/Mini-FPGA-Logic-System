`timescale 1ns/1ps
module alu(input wire [3:0] A,B,input wire [2:0] SEL,output reg [3:0] RESULT,output reg CARRY);
always @* begin RESULT=4'b0000; CARRY=1'b0; case(SEL)
3'b000:{CARRY,RESULT}={1'b0,A}+{1'b0,B};
3'b001:RESULT=A-B; 3'b010:RESULT=A&B; 3'b011:RESULT=A|B;
3'b100:RESULT=A^B; 3'b101:RESULT=~A;
3'b110:RESULT=(A>B)?4'b0001:4'b0000; 3'b111:RESULT=(A==B)?4'b0001:4'b0000;
default:begin RESULT=4'b0000; CARRY=1'b0; end endcase end
endmodule
