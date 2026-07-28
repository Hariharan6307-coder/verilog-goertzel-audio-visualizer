module goertzel #(
    parameter signed [15:0] COEFF = 16'sd0,
    parameter integer N = 100
) (
    input clk,
    input rst,
    input sample_valid,
    input signed [15:0] sample_in,
    output reg signed [63:0] power,
    output reg power_valid
);

  reg signed [31:0] s1, s2;
  reg [7:0] count;

  wire signed [63:0] mult_result = (COEFF * s1) >>> 14;

  always @(posedge clk) begin
    power_valid <= 0;

    if (rst) begin
      s1 <= 0;
      s2 <= 0;
      count <= 0;
    end else if (sample_valid) begin
      if (count == N) begin
        power <= (s1 * s2) + (s2 * s2) - ((COEFF * s1 * s2) >>> 14);
        power_valid <= 1;
        s1 <= 0;
        s2 <= 0;
        count <= 0;
      end else begin
        s2 <= s1;
        s1 <= sample_in + mult_result - s2;
        count <= count + 1;
      end
    end
  end

endmodule

