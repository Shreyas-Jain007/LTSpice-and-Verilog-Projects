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
