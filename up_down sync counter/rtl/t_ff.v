module t_ff(
    input t,clk,reset,
    output reg q,
    output q_bar
);

always @(posedge clk or posedge reset)
begin
    if(reset)
        q<=0;
    else if(t)
        q<= ~q;
    else   
        q<= q;
end

assign q_bar = ~q;

endmodule

    