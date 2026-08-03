module pipo(
    input [3:0] data_in,
    input clk,reset,
    output [3:0] data_out
);


d_ff d0(
    .clk(clk),
    .reset(reset),
    .d(data_in[0]),
    .q(data_out[0])
);


d_ff d1(
    .clk(clk),
    .reset(reset),
    .d(data_in[1]),
    .q(data_out[1])
);

d_ff d2(
    .clk(clk),
    .reset(reset),
    .d(data_in[2]),
    .q(data_out[2])
);


d_ff d3(
    .clk(clk),
    .reset(reset),
    .d(data_in[3]),
    .q(data_out[3])
);


endmodule
