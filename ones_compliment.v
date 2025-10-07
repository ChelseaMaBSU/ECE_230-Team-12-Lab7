module ones_compliment(
    input [3:0] A,
    input [3:0] B,
    output [3:0] Y
);

    wire [4:0] carry1;
    wire [4:0] carry2;
    wire [3:0] AplusB;
    wire around;
    
    full_adder b1 (
        .A(A[0]),
        .B(B[0]),
        .Y(AplusB[0]),
        .Cin(0),
        .Cout(carry1[0])
        );
        
     full_adder b2(
        .A(A[1]),
        .B(B[1]),
        .Y(AplusB[1]),
        .Cin(carry1[0]),
        .Cout(carry2[1])
        );
        
      full_adder b3(
        .A(A[2]),
        .B(B[2]),
        .Y(AplusB[2]),
        .Cin(carry2[1]),
        .Cout(carry1[2])
        );
       
       full_adder b4(
        .A(A[3]),
        .B(B[0]),
        .Y(AplusB[3]),
        .Cin(carry1[2]),
        .Cout(around)
        );
        
        // second addition
        full_adder b5(
        .A(AplusB[0]),
        .B(1'b0),
        .Y(Y[0]),
        .Cin(around),
        .Cout(carry2[0])
        );
        
        full_adder b6(
        .A(AplusB[1]),
        .B(1'b0),
        .Y(Y[1]),
        .Cin(carry2[1]),
        .Cout(around)
        );
        
        full_adder b7(
        .A(AplusB[2]),
        .B(1'b0),
        .Y(Y[2]),
        .Cin(around),
        .Cout(carry2[2])
        );
        
        full_adder b8(
        .A(AplusB[3]),
        .B(1'b0),
        .Y(Y[3]),
        .Cin(carry2[2])
        );
        
        
endmodule