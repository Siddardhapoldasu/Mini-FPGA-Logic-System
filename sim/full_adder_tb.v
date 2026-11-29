`timescale 1ns/1ps
module full_adder_tb;
reg A,B,CIN; wire SUM,COUT; integer i,errors; reg [1:0] expected;
full_adder dut(.A(A),.B(B),.CIN(CIN),.SUM(SUM),.COUT(COUT));
initial begin errors=0; for(i=0;i<8;i=i+1) begin {A,B,CIN}=i[2:0]; #10; expected=A+B+CIN; if({COUT,SUM}!==expected) errors=errors+1; end
if(errors==0) $display("PASS: full adder"); else $fatal(1,"Full adder tests failed"); $finish; end
endmodule
