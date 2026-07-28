module spectrum (
    input clk,
    input rst,
    input sample_valid,
    input signed [15:0] sample_in,
    output [63:0] power0,
    power1,
    power2,
    power3,
    output [63:0] power4,
    power5,
    power6,
    power7,
    output power_valid
);

  goertzel #(
      .COEFF(16'sd32763),
      .N(480)
  ) band0 (
      .clk(clk),
      .rst(rst),
      .sample_valid(sample_valid),
      .sample_in(sample_in),
      .power(power0),
      .power_valid(power_valid)
  );

  goertzel #(
      .COEFF(16'sd32758),
      .N(480)
  ) band1 (
      .clk(clk),
      .rst(rst),
      .sample_valid(sample_valid),
      .sample_in(sample_in),
      .power(power1),
      .power_valid()
  );

  goertzel #(
      .COEFF(16'sd32725),
      .N(480)
  ) band2 (
      .clk(clk),
      .rst(rst),
      .sample_valid(sample_valid),
      .sample_in(sample_in),
      .power(power2),
      .power_valid()
  );

  goertzel #(
      .COEFF(16'sd32590),
      .N(480)
  ) band3 (
      .clk(clk),
      .rst(rst),
      .sample_valid(sample_valid),
      .sample_in(sample_in),
      .power(power3),
      .power_valid()
  );

  goertzel #(
      .COEFF(16'sd32051),
      .N(480)
  ) band4 (
      .clk(clk),
      .rst(rst),
      .sample_valid(sample_valid),
      .sample_in(sample_in),
      .power(power4),
      .power_valid()
  );

  goertzel #(
      .COEFF(16'sd29937),
      .N(480)
  ) band5 (
      .clk(clk),
      .rst(rst),
      .sample_valid(sample_valid),
      .sample_in(sample_in),
      .power(power5),
      .power_valid()
  );

  goertzel #(
      .COEFF(16'sd21926),
      .N(480)
  ) band6 (
      .clk(clk),
      .rst(rst),
      .sample_valid(sample_valid),
      .sample_in(sample_in),
      .power(power6),
      .power_valid()
  );

  goertzel #(
      .COEFF(-16'sd3426),
      .N(480)
  ) band7 (
      .clk(clk),
      .rst(rst),
      .sample_valid(sample_valid),
      .sample_in(sample_in),
      .power(power7),
      .power_valid()
  );

endmodule

