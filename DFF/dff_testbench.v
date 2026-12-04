`timescale 1ns/1ps

module tb_dff;

    reg clk, d;
    wire q, qb;

    // Instantiate the D flip-flop
    dff uut (
        .clk(clk),
        .d(d),
        .q(q),
        .qb(qb)
    );

    // Generate clock
    always #5 clk = ~clk;

    // Apply test inputs
    initial begin
        clk = 0;
        d = 0;

        #10 d = 1;
        #10 d = 0;
        #10 d = 1;
        #10 d = 0;

        #10 $finish;
    end

    // Display simulation results
    initial begin
        $monitor("Time=%0t | clk=%b | d=%b | q=%b | qb=%b",
                 $time, clk, d, q, qb);
    end

    // Generate waveform file
    initial begin
        $dumpfile("dff.vcd");
        $dumpvars(0, tb_dff);
    end

endmodule