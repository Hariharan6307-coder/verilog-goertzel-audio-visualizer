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
  real angle1, angle2, angle3;
  real wave1, wave2, wave3;

  initial begin
    $dumpfile("spectrum_tb.vcd");
    $dumpvars(0, spectrum_tb);

    rst = 1;
    #40 rst = 0;

    for (i = 0; i < 5 * 481; i = i + 1) begin
      angle1 = 2.0 * 3.14159265 * 200.0 * i / 48000.0;
      wave1 = $sin(angle1) * 8000.0;

      angle2 = 2.0 * 3.14159265 * 1600.0 * i / 48000.0;
      wave2 = $sin(angle2) * 10000.0;

      angle3 = 2.0 * 3.14159265 * 6400.0 * i / 48000.0;
      wave3 = $sin(angle3) * 4000.0;

      sample_in = $rtoi(wave1 + wave2 + wave3);

      sample_valid = 1;
      #20;
      sample_valid = 0;
      #20;
    end
    #40;
    $finish;
  end

  always @(posedge power_valid) begin
    $display("band0(100)=%0d band1(200)=%0d band2(400)=%0d band3(800)=%0d", power0, power1, power2,
             power3);
    $display("band4(1600)=%0d band5(3200)=%0d band6(6400)=%0d band7(12800)=%0d", power4, power5,
             power6, power7);
    $display("---");
  end

endmodule
