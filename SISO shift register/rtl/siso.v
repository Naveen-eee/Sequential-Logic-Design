module siso(
    input clk,data_in,reset,
    output data_out,
    output [3:0] q
);

d_ff d0(
    .clk(clk),
    .reset(reset),
    .d(data_in),
    .q(q[0])
);

d_ff d1(
    .clk(clk),
    .reset(reset),
    .d(q[0]),
    .q(q[1])
);

d_ff d2(
    .clk(clk),
    .reset(reset),
    .d(q[1]),
    .q(q[2])
);

d_ff d3(
    .clk(clk),
    .reset(reset),
    .d(q[2]),
    .q(q[3])
);

assign data_out = q[3];
endmodule

