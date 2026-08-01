module d_latch(
    input enb,d,
    output reg q,
    output q_bar
);

always @(*)
begin
    if(enb)
        if(d)
            q=d;
        else
            q=0;
    else
        if(d)
            q=q;
        else
            q=q;
end

assign q_bar = ~q;

endmodule
