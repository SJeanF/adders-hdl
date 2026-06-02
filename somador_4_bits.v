module full_adder (
    input A,
    input B,
    input Cin,
    output S,
    output Cout
);

    wire w0;  
    wire w1;  
    wire w2; 

    xor x0 (w0, A, B);      
    xor x1 (S, w0, Cin);    

    and a0 (w1, A, B);         
    and a1 (w2, Cin, w0); 
    
    or  o0  (Cout, w1, w2);

endmodule


module four_bits_adder (
    input N0, N1, N2, N3,
    input M0, M1, M2, M3,      
    input Cin0,          
    output S0, S1, S2, S3,   
    output Cout         
);

    wire I0, I1, I2;

    full_adder adder0 (
        .A(N0),
        .B(M0),
        .Cin(Cin0),
        .S(S0),
        .Cout(I0)   
    );

    full_adder adder1 (
        .A(N1),
        .B(M1),
        .Cin(I0),     
        .S(S1),
        .Cout(I1)
    );

    full_adder adder2 (
        .A(N2),
        .B(M2),
        .Cin(I1),     
        .S(S2),
        .Cout(I2)
    );

    full_adder adder3 (
        .A(N3),
        .B(M3),
        .Cin(I2),     
        .S(S3),
        .Cout(Cout)   
    );

endmodule