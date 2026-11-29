`timescale 1ns/1ps
module alu_tb;
reg [3:0] A,B; reg [2:0] SEL; wire [3:0] RESULT; wire CARRY; integer errors;
alu dut(.A(A),.B(B),.SEL(SEL),.RESULT(RESULT),.CARRY(CARRY));
task check; input [2:0] op; input [3:0] er; input ec; begin SEL=op; #10; if(RESULT!==er || CARRY!==ec) begin $display("FAIL op=%b got=%h/%b expected=%h/%b",op,RESULT,CARRY,er,ec); errors=errors+1; end end endtask
initial begin errors=0; A=5; B=3;
check(3'b000,8,0); check(3'b001,2,0); check(3'b010,1,0); check(3'b011,7,0);
check(3'b100,6,0); check(3'b101,10,0); check(3'b110,1,0); check(3'b111,0,0);
A=15; B=1; check(3'b000,0,1); A=7; B=7; check(3'b111,1,0);
if(errors==0) $display("PASS: all ALU tests passed."); else $fatal(1,"ALU tests failed: %0d",errors); $finish; end
endmodule
