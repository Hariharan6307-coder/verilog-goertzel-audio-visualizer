`timescale 1ns / 1ns

module visualiser_core_tb;

  reg clk = 0;
  reg rst = 1;
  reg sample_valid = 0;
  reg signed [15:0] sample_in;

  wire [6:0] bar0, bar1, bar2, bar3, bar4, bar5, bar6, bar7;

  visualiser_core dut (
      .clk(clk),
      .rst(rst),
      .sample_valid(sample_valid),
      .sample_in(sample_in),
      .bar0(bar0),
      .bar1(bar1),
      .bar2(bar2),
      .bar3(bar3),
      .bar4(bar4),
      .bar5(bar5),
      .bar6(bar6),
      .bar7(bar7)
  );

  always #10 clk = ~clk;

  integer i;
  real angle1, angle2, angle3;
  real wave1, wave2, wave3;

  initial begin
    $dumpfile("visualiser_core_tb.vcd");
    $dumpvars(0, visualiser_core_tb);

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

  always @(posedge dut.power_valid) begin
    $display("bar0=%0d bar1=%0d bar2=%0d bar3=%0d bar4=%0d bar5=%0d bar6=%0d bar7=%0d", bar0, bar1,
             bar2, bar3, bar4, bar5, bar6, bar7);
  end

endmodule
