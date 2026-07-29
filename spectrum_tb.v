`timescale 1ns / 1ns

module spectrum_tb;

  reg clk = 0;
  reg rst = 0;
  reg sample_valid = 0;
  reg signed [15:0] sample_in;

  wire signed [63:0] power0, power1, power2, power3;
  wire signed [63:0] power4, power5, power6, power7;
  wire power_valid;

  spectrum dut (
      .clk(clk),
      .rst(rst),
      .sample_valid(sample_valid),
      .sample_in(sample_in),
      .power0(power0),
      .power1(power1),
      .power2(power2),
      .power3(power3),
      .power4(power4),
      .power5(power5),
      .power6(power6),
      .power7(power7),
      .power_valid(power_valid)
  );

  always #10 clk = ~clk;

  integer i, t;
  real angle;

  real freq;

  initial begin
    $dumpfile("spectrum_tb.vcd");
    $dumpvars(0, spectrum_tb);

    for (t = 0; t < 8; t = t + 1) begin
      rst = 1;
      #40 rst = 0;

      case (t)
        0: freq = 100.0;
        1: freq = 200.0;
        2: freq = 400.0;
        3: freq = 800.0;
        4: freq = 1600.0;
        5: freq = 3200.0;
        6: freq = 6400.0;
        7: freq = 12800.0;
        default: freq = 0.0;
      endcase

      for (i = 0; i < 481; i = i + 1) begin
        angle = 2.0 * 3.14159265 * freq * i / 48000.0;
        sample_in = $rtoi($sin(angle) * 16000.0);
        sample_valid = 1;
        #20;
        sample_valid = 0;
        #20;
      end
      #40;
      $display("--- Test Tone = %0.0f Hz ---", freq);
      $display("  band0(100Hz)=%0d  band1(200Hz)=%0d  band2(400Hz)=%0d  band3(800Hz)=%0d", power0,
               power1, power2, power3);
      $display("  band4(1600Hz)=%0d  band5(3200Hz)=%0d  band6(6400Hz)=%0d  band7(12800Hz)=%0d",
               power4, power5, power6, power7);
    end
    $finish;
  end

endmodule
