`timescale 1ns/1ps

module universal_shift_register_tb;

reg clk;
reg reset;
reg [1:0] mode;
reg serial_left;
reg serial_right;
reg [3:0] data_in;

wire [3:0] q;

universal_shift_register dut(
    .clk(clk),
    .reset(reset),
    .mode(mode),
    .serial_left(serial_left),
    .serial_right(serial_right),
    .data_in(data_in),
    .q(q)
);


initial
    clk = 0;

always
    #5 clk = ~clk;


initial
begin
    // Reset
    reset = 1;
    mode = 2'b00;
    serial_left = 0;
    serial_right = 0;
    data_in = 4'b0000;
    #10;

    // Release Reset
    reset = 0;

    // Parallel Load (1010)
    mode = 2'b11;
    data_in = 4'b1010;
    #10;

    // Hold
    mode = 2'b00;
    #20;

    // Shift Right
    mode = 2'b01;
    serial_right = 1;
    #10;

    serial_right = 0;
    #10;

    serial_right = 1;
    #10;

    serial_right = 0;
    #10;

    // Parallel Load (1100)
    mode = 2'b11;
    data_in = 4'b1100;
    #10;

    // Shift Left
    mode = 2'b10;
    serial_left = 1;
    #10;

    serial_left = 0;
    #10;

    serial_left = 1;
    #10;

    serial_left = 0;
    #10;

    $finish;
end



endmodule