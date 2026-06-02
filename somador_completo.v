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

