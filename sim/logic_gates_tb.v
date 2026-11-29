`timescale 1ns/1ps
module logic_gates_tb;
reg A,B; wire AND_OUT,OR_OUT,NOT_A_OUT,XOR_OUT; integer i,errors;
logic_gates dut(A,B,AND_OUT,OR_OUT,NOT_A_OUT,XOR_OUT);
initial begin errors=0; for(i=0;i<4;i=i+1) begin {A,B}=i[1:0]; #10;
if(AND_OUT!==(A&B)||OR_OUT!==(A|B)||NOT_A_OUT!==(~A)||XOR_OUT!==(A^B)) errors=errors+1; end
if(errors==0) $display("PASS: logic gates"); else $fatal(1,"Logic gate tests failed"); $finish; end
endmodule
