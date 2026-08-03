module universal_shift_register(
    input clk,
    input reset,
    input [1:0] mode,
    input serial_left,
    input serial_right,
    input [3:0] data_in,
    output [3:0] q
);

wire d0, d1, d2, d3;
/*
    00-hold
    01-shift right
    10-shift left
    11- paralled load
*/
assign d0 = (mode == 2'b00) ? q[0] :
            (mode == 2'b01) ? serial_right :
            (mode == 2'b10) ? q[1] :
                              data_in[0];

assign d1 = (mode == 2'b00) ? q[1] :
            (mode == 2'b01) ? q[0] :
            (mode == 2'b10) ? q[2] :
                              data_in[1];

assign d2 = (mode == 2'b00) ? q[2] :
            (mode == 2'b01) ? q[1] :
            (mode == 2'b10) ? q[3] :
                              data_in[2];

assign d3 = (mode == 2'b00) ? q[3] :
            (mode == 2'b01) ? q[2] :
            (mode == 2'b10) ? serial_left :
                              data_in[3];


d_ff ff0(
    .clk(clk),
    .reset(reset),
    .d(d0),
    .q(q[0]),
    .q_bar()
);

d_ff ff1(
    .clk(clk),
    .reset(reset),
    .d(d1),
    .q(q[1]),
    .q_bar()
);

d_ff ff2(
    .clk(clk),
    .reset(reset),
    .d(d2),
    .q(q[2]),
    .q_bar()
);

d_ff ff3(
    .clk(clk),
    .reset(reset),
    .d(d3),
    .q(q[3]),
    .q_bar()
);

endmodule