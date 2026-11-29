`timescale 1ns/1ps
// Demo: SW is operand A, operand B is fixed at 3, BTN selects ALU operation.
module arty_a7_top(input wire [3:0] SW,input wire [2:0] BTN,output wire [4:0] LED);
wire [3:0] result; wire carry;
alu u_alu(.A(SW),.B(4'b0011),.SEL(BTN),.RESULT(result),.CARRY(carry));
assign LED[3:0]=result; assign LED[4]=carry;
endmodule
