`timescale 1ns/1ps

module tb_D_ff;
    reg  D;
    reg  CLK;
    reg  AR;
    wire Q;
    wire nQ;
    
    D_ff dut (
        .D   (D),
        .CLK (CLK),
        .AR  (AR),
        .Q   (Q),
        .nQ  (nQ)
    );

    initial CLK = 1'b0;
    always #5 CLK = ~CLK;

    initial begin
        $timeformat(-9, 0, " ns", 0);
        $dumpfile("D_ff.vcd");
        $dumpvars(0, tb_D_ff);
        $monitor("t=%0t  CLK=%b AR=%b D=%b  ->  Q=%b nQ=%b",
                 $time, CLK, AR, D, Q, nQ);

        D  = 1'b0;
        AR = 1'b1;
        #3 AR = 1'b0;          

        
        #5 D  = 1'b1;          
        #9 D  = 1'b0;          
        #15 D = 1'b1;          

        #15 AR = 1'b1;         
        #2  AR = 1'b0;        

        #9 D  = 1'b0;          
        #14 D = 1'b1;          
        #10 D = 1'b0;          
        #18 $finish;           
    end
endmodule
