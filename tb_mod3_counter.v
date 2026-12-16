`timescale 1ns/1ps

module tb_mod3_counter;
    reg        CLK;
    reg        AR;
    reg        UP_DN;
    wire [3:0] Y;

    mod3_counter dut (
        .CLK   (CLK),
        .AR    (AR),
        .UP_DN (UP_DN),
        .Y     (Y)
    );

    initial CLK = 1'b0;
    always #5 CLK = ~CLK;

    initial begin
        $timeformat(-9, 0, " ns", 0);
        $dumpfile("mod3_counter.vcd");
        $dumpvars(0, tb_mod3_counter);
        $monitor("t=%0t  CLK=%b AR=%b UP_DN=%b  ->  Y=%b (%0d)",
                 $time, CLK, AR, UP_DN, Y, Y);

        AR    = 1'b1;
        UP_DN = 1'b1;
        #3 AR = 1'b0;

        #35 UP_DN = 1'b0;
        #40 UP_DN = 1'b1;

        #19 AR = 1'b1;
        #2  AR = 1'b0;

        #9 UP_DN = 1'b0;
        #22 $finish;
    end
endmodule
