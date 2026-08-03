
module D_FF(clock,D,Q,rst);
input clock,D,rst;
output reg Q;
always@(posedge clock or posedge rst)
begin
    if(rst)
        Q <= 0;
    else
        Q <= D;
end
endmodule




module seq_010(
input clock,
input D,
input rst,
output D_FF_out,
output D_FF1_out
);

D_FF D1(
.D(D),
.Q(D_FF_out),
.clock(clock)
.rst(rst)
);

D_FF1_D1(
.D(D_FF_out),
.Q(D_FF1_out),
.clock(clock)
);

endmodule
