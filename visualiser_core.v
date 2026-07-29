module visualiser_core (
    input clk,
    input rst,
    input sample_valid,
    input signed [15:0] sample_in,
    output [6:0] bar0,
    bar1,
    bar2,
    bar3,
    bar4,
    bar5,
    bar6,
    bar7
);

  wire signed [63:0] power0, power1, power2, power3, power4, power5, power6, power7;
  wire power_valid;
  wire [63:0] peak0, peak1, peak2, peak3, peak4, peak5, peak6, peak7;

  spectrum spectrum_inst (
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

  peak_hold #(
      .DECAY(64'd50000000)
  ) ph0 (
      .clk(clk),
      .rst(rst),
      .update(power_valid),
      .power_in(power0),
      .peak(peak0)
  );
  peak_hold #(
      .DECAY(64'd50000000)
  ) ph1 (
      .clk(clk),
      .rst(rst),
      .update(power_valid),
      .power_in(power1),
      .peak(peak1)
  );
  peak_hold #(
      .DECAY(64'd50000000)
  ) ph2 (
      .clk(clk),
      .rst(rst),
      .update(power_valid),
      .power_in(power2),
      .peak(peak2)
  );
  peak_hold #(
      .DECAY(64'd50000000)
  ) ph3 (
      .clk(clk),
      .rst(rst),
      .update(power_valid),
      .power_in(power3),
      .peak(peak3)
  );
  peak_hold #(
      .DECAY(64'd50000000)
  ) ph4 (
      .clk(clk),
      .rst(rst),
      .update(power_valid),
      .power_in(power4),
      .peak(peak4)
  );
  peak_hold #(
      .DECAY(64'd50000000)
  ) ph5 (
      .clk(clk),
      .rst(rst),
      .update(power_valid),
      .power_in(power5),
      .peak(peak5)
  );
  peak_hold #(
      .DECAY(64'd50000000)
  ) ph6 (
      .clk(clk),
      .rst(rst),
      .update(power_valid),
      .power_in(power6),
      .peak(peak6)
  );
  peak_hold #(
      .DECAY(64'd50000000)
  ) ph7 (
      .clk(clk),
      .rst(rst),
      .update(power_valid),
      .power_in(power7),
      .peak(peak7)
  );


  bar_scaler #(
      .MAX_BAR(63)
  ) bs0 (
      .clk(clk),
      .rst(rst),
      .update(power_valid),
      .peak_in(peak0),
      .bar_out(bar0)
  );
  bar_scaler #(
      .MAX_BAR(63)
  ) bs1 (
      .clk(clk),
      .rst(rst),
      .update(power_valid),
      .peak_in(peak1),
      .bar_out(bar1)
  );
  bar_scaler #(
      .MAX_BAR(63)
  ) bs2 (
      .clk(clk),
      .rst(rst),
      .update(power_valid),
      .peak_in(peak2),
      .bar_out(bar2)
  );
  bar_scaler #(
      .MAX_BAR(63)
  ) bs3 (
      .clk(clk),
      .rst(rst),
      .update(power_valid),
      .peak_in(peak3),
      .bar_out(bar3)
  );
  bar_scaler #(
      .MAX_BAR(63)
  ) bs4 (
      .clk(clk),
      .rst(rst),
      .update(power_valid),
      .peak_in(peak4),
      .bar_out(bar4)
  );
  bar_scaler #(
      .MAX_BAR(63)
  ) bs5 (
      .clk(clk),
      .rst(rst),
      .update(power_valid),
      .peak_in(peak5),
      .bar_out(bar5)
  );
  bar_scaler #(
      .MAX_BAR(63)
  ) bs6 (
      .clk(clk),
      .rst(rst),
      .update(power_valid),
      .peak_in(peak6),
      .bar_out(bar6)
  );
  bar_scaler #(
      .MAX_BAR(63)
  ) bs7 (
      .clk(clk),
      .rst(rst),
      .update(power_valid),
      .peak_in(peak7),
      .bar_out(bar7)
  );

endmodule
