module piso_tb;
    reg [3:0] data_in;
    reg clk,reset,mode;
    wire data_out;
    wire[3:0] q;

piso dut(
    .clk(clk),
    .reset(reset),
    .mode(mode),
    .data_out(data_out),
    .data_in(data_in),
    .q(q)
);

initial
    clk=0;

always
    #5 clk = ~clk;

initial
begin
    reset=1;data_in=4'b1100;mode=1'b0;
    #10;
    reset=0;data_in=4'b1100;mode=1'b1;
    #40;
    reset=0;data_in=4'b1100;mode=1'b0;
    #60;
    $finish;
end
endmodule
