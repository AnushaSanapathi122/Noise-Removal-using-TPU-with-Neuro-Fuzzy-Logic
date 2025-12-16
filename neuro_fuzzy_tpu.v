//-----------------------------
// Module 1: Membership Unit
//-----------------------------
module membership_unit(
    input  [7:0] noise_in,
    output reg [7:0] mu_low,
    output reg [7:0] mu_med,
    output reg [7:0] mu_high
);
    always @(*) begin
        if (noise_in <= 8'd85) begin
            mu_low  = 8'd255 - (3 * noise_in);
            mu_med  = (3 * noise_in);
            mu_high = 8'd0;
        end
        else if (noise_in <= 8'd170) begin
            mu_low  = 8'd0;
            mu_med  = 8'd255 - (3 * (noise_in - 8'd85));
            mu_high = (3 * (noise_in - 8'd85));
        end
        else begin
            mu_low  = 8'd0;
            mu_med  = 8'd0;
            mu_high = 8'd255;
        end
    end
endmodule

//-----------------------------
// Module 2: Rule Evaluation Unit
//-----------------------------
module rule_eval_unit(
    input  [7:0] mu_low,
    input  [7:0] mu_med,
    input  [7:0] mu_high,
    output [15:0] rule_out
);
    parameter w_low  = 8'd10;
    parameter w_med  = 8'd20;
    parameter w_high = 8'd40;

    assign rule_out = (mu_low * w_low) +
                      (mu_med * w_med) +
                      (mu_high * w_high);
endmodule

//-----------------------------
// Module 3: TPU Compute Unit
//-----------------------------
module tpu_compute_unit(
    input  [15:0] rule_out,
    input  [7:0]  noisy_signal,
    output [15:0] filtered_signal
);
    wire [15:0] correction = rule_out >> 8;
    wire [15:0] noisy_ext  = {8'b0, noisy_signal};

    assign filtered_signal = (noisy_ext > correction) ?
                             (noisy_ext - correction) :
                             16'd0;
endmodule

//-----------------------------
// Module 4: Output Unit
//-----------------------------
module output_unit(
    input  [15:0] filtered_signal,
    output [7:0] clean_signal
);
    assign clean_signal = filtered_signal[7:0];
endmodule

//-----------------------------
// Top-Level Module
//-----------------------------
module neuro_fuzzy_top(
    input  [7:0] noise_in,
    input  [7:0] noisy_signal,
    output [7:0] clean_signal
);
    wire [7:0]  mu_low, mu_med, mu_high;
    wire [15:0] rule_out;
    wire [15:0] filtered_signal;

    membership_unit   U1(.noise_in(noise_in), .mu_low(mu_low), .mu_med(mu_med), .mu_high(mu_high));
    rule_eval_unit    U2(.mu_low(mu_low), .mu_med(mu_med), .mu_high(mu_high), .rule_out(rule_out));
    tpu_compute_unit  U3(.rule_out(rule_out), .noisy_signal(noisy_signal), .filtered_signal(filtered_signal));
    output_unit       U4(.filtered_signal(filtered_signal), .clean_signal(clean_signal));
endmodule