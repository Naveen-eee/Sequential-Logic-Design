`timescale 1ns/1ps
module pipo_tb;
    reg clk,reset;
    reg [3:0] data_in;
    wire [3:0] data_out;

pipo dut(
    .clk(clk),
    .reset(reset),
    .data_in(data_in),
    .data_out(data_out)
);

initial
    clk=0;

always
    #5 clk = ~clk;

initial
begin
    reset=1;data_in=4'b000;
    #10;
    reset=0;data_in=4'b1010;
    #20;
    reset=0;data_in=4'b0101;
    #20;
    $finish;
end
endmodule
