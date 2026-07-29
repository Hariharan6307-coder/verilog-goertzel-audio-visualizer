`timescale 1ns / 1ns

module goertzel_tb;

  reg clk = 0;
  reg rst = 1;
  reg sample_valid = 0;
  reg signed [15:0] sample_in;
  wire signed [63:0] power;
  wire power_valid;

  goertzel #(
      .COEFF(16'sd32506),
      .N(100)
  ) dut (
      .clk(clk),
      .rst(rst),
      .sample_valid(sample_valid),
      .sample_in(sample_in),
      .power(power),
      .power_valid(power_valid)
  );

  always #10 clk = ~clk;

  integer i;
  real angle;

  initial begin
    $dumpfile("goertzel_tb.vcd");
    $dumpvars(0, goertzel_tb);

    rst = 1;
    #40 rst = 0;

    for (i = 0; i < 200; i = i + 1) begin
      angle = 2.0 * 3.14159265 * 5000.0 * i / 48000.0;
      sample_in = $rtoi($sin(angle) * 16000.0);
      sample_valid = 1;
      #20;
      sample_valid = 0;
      #20;
    end

    #200 $finish;

  end

  always @(posedge power_valid) begin
    $display("Time=%0t Power=%d", $time, power);
  end

endmodule
