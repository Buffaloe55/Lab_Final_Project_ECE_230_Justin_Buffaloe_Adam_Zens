module adder6(
    input  [5:0] A,
    input  [5:0] B,
    output [5:0] Sum
);
    wire [4:0] carry;

    full_adder bit0 (
        .A(A[0]),
        .B(B[0]), 
        .Cin(1'b0),
        .Sum(Sum[0]), 
        .Cout(carry[0])
    );

    full_adder bit1 (
        .A(A[1]), 
        .B(B[1]), 
        .Cin(carry[0]),
        .Sum(Sum[1]), 
        .Cout(carry[1])
    );

    full_adder bit2 (
        .A(A[2]), 
        .B(B[2]), 
        .Cin(carry[1]),
        .Sum(Sum[2]), 
        .Cout(carry[2])
    );

    full_adder bit3 (
        .A(A[3]), 
        .B(B[3]), 
        .Cin(carry[2]),
        .Sum(Sum[3]), 
        .Cout(carry[3])
    );

    full_adder bit4 (
        .A(A[4]), 
        .B(B[4]), 
        .Cin(carry[3]),
        .Sum(Sum[4]), 
        .Cout(carry[4])
    );

    full_adder bit5 (
        .A(A[5]), 
        .B(B[5]), 
        .Cin(carry[4]),
        .Sum(Sum[5]), 
        .Cout()
    );
endmodule