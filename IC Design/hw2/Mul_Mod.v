`include "RCA.v"
module Mul_Mod (
    input  [22:0] A,
    input  [22:0] B,
    output [23:0] Z
);
    localparam Q = 24'd8380417;
////////////////////////////////////////////////////////////top part
    wire [28:0] product1;
    wire [39:0] product2;

    assign product1 = A * B[22:17];
    assign product2 = A * B[16:0];

    wire [46:0] U;
    RCA #(.width(46)) rca0 
    (
        .x({product1, 17'b0}), 
        .y({6'b0, product2}), 
        .c_in(1'b0), 
        .s(U[45:0]), 
        .c_out(U[46])
    );
////////////////////////////////////////////////////////////mid part

    wire [23:0] V0;
    wire [34:0] V1;
    wire [24:0] V2;
    wire [25:0] V3;
    wire [34:0] V4;
    wire [23:0] Y;

    assign V0[23:0] = U[45:22];
    assign Y = U[23:0];

    RCA #(.width(24)) rca1
    (
        .x(V0[23:0]), 
        .y({10'b0, V0[23:10]}), 
        .c_in(1'b0), 
        .s(V1[33:10]), 
        .c_out(V1[34])
    );
    assign V1[9:0] = V0[9:0];

    RCA #(.width(24)) rca2
    (
        .x({1'b0, V0[23:1]}), 
        .y(V0[23:0]),
        .c_in(1'b0),
        .s(V2[23:0]),
        .c_out(V2[24])
    );

    RCA #(.width(25)) rca3
    (
        .x({V0[23:0], 1'b0}), 
        .y(V2), 
        .c_in(1'b0), 
        .s(V3[24:0]), 
        .c_out(V3[25])
    );

    RCA #(.width(35)) rca4
    (
        .x(V1), 
        .y({21'b0, V3[25:12]}), 
        .c_in(1'b0), 
        .s(V4), 
        .c_out() //just ignore the c_out
    );

////////////////////////////////////////////////////////////bot part    
    wire [23:0] W0;
    wire [10:0] W1;
    wire [23:0] X;

    assign W0 = V4[34:11];
    assign X[12:0] = W0[12:0];

    RCA #(.width(11)) rca5
    (
        .x(W0[23:13]), 
        .y(~W0[10:0]), //complement 
        .c_in(1'b1),   //+1 for minus operation
        .s(W1), 
        .c_out()
    );

    assign X[22:13] = W1[9:0];
    assign X[23] = W0[0] ^ W1[10];

////////////////////////////////////////////////////////////final part
    wire [23:0] XY;
    wire [23:0] XYQ;
    wire        sign;
    RCA #(.width(24)) rca6
    (
        .x(~X), 
        .y(Y), 
        .c_in(1'b1), 
        .s(XY), 
        .c_out()
    );

    RCA #(.width(24)) rca7
    (
        .x(XY), 
        .y(~Q), 
        .c_in(1'b1), 
        .s(XYQ), 
        .c_out(sign)
    );

    assign Z = sign? XYQ : XY;

endmodule
