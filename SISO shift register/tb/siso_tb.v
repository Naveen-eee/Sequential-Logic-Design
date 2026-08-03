module siso_tb;
    reg clk,reset,data_in;
    wire [3:0] q;
    wire data_out;

siso dut(
    .clk(clk),
    .reset(reset),
    .data_in(data_in),
    .q(q),
    .data_out(data_out)
);


initial
    clk = 0;

always
    #5 clk = ~clk;

initial
begin
    reset=1;data_in=1;
    #10;
    reset=0;data_in=1;  //1011
    #10;
    reset=0;data_in=0;
    #10;
    reset=0;data_in=1;
    #10;
    reset=0;data_in=1;
    #10;
    reset=0;data_in=0;
    #10;
    reset=0;data_in=0;
    #10;
    reset=0;data_in=0;
    #10;
    reset=0;data_in=0;
    #10;
    reset=0;data_in=0;
    #10;
    $finish;
end
endmodule

