module mux2_6(
    input [5:0] a,
    input [5:0] b,
    input sel,
    output [5:0] y
);
    assign y = sel ? b : a;
endmodule