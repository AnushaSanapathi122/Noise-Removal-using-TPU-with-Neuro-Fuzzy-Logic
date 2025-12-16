`timescale 1ns/1ps

module tb_neuro_fuzzy_top;

    reg  [7:0] noise_in;
    reg  [7:0] noisy_signal;
    wire [7:0] clean_signal;

    // DUT instance
    neuro_fuzzy_top DUT (
        .noise_in(noise_in),
        .noisy_signal(noisy_signal),
        .clean_signal(clean_signal)
    );

    // VCD dump
    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_neuro_fuzzy_top);
    end

    initial begin
        $display("noise_in  mu_low  mu_med  mu_high  rule_out  clean_signal", );

        noisy_signal = 8'd100;

        noise_in = 8'd10;  #20;
        noise_in = 8'd80;  #20;
        noise_in = 8'd120; #20;
        noise_in = 8'd160; #20;
        noise_in = 8'd200; #20;

        $finish;
    end

endmodule
