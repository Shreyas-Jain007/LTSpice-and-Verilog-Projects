module D_ff (input D, input CLK, input AR, output Q, output nQ);

    wire S_m, R_m, S_s, R_s;
    wire Q_m, nQ_m;
    wire nCLK, nD;

    not g0 (nCLK, CLK);

    and g1 (S_m, D, nCLK);
    not g2 (nD,  D);
    and g3 (R_m, nD, nCLK);

    nor g4 (Q_m,  R_m, nQ_m, AR);
    nor g5 (nQ_m, S_m, Q_m);

    and g6 (S_s, Q_m,  CLK);
    and g7 (R_s, nQ_m, CLK);

    nor g8 (Q,   R_s, nQ,  AR);
    nor g9 (nQ,  S_s, Q);

endmodule

module mod3_counter (input CLK, input AR, input UP_DN, output [3:0] Y);

    wire Q0, Q1, nQ0, nQ1;
    wire D0, D1;
    wire xor_q0_updn, xnor_q1_updn;
    supply0 gnd;

    
    D_ff ff0 (.D(D0), .CLK(CLK), .AR(AR), .Q(Q0), .nQ(nQ0));
    D_ff ff1 (.D(D1), .CLK(CLK), .AR(AR), .Q(Q1), .nQ(nQ1));


    xor g0 (xor_q0_updn, Q0, UP_DN);
    nor  g1 (D1, Q1, xor_q0_updn);

    xnor  g2 (xnor_q1_updn, Q1, UP_DN);
    nor  g3 (D0, Q0, xnor_q1_updn);

    
    buf  g4 (Y[0], gnd);
    buf  g5 (Y[1], nQ0);
    buf  g6 (Y[2], Q0);
    buf  g7 (Y[3], Q1);

endmodule
