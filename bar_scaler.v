module bar_scaler #(
    parameter MAX_BAR = 63
) (
    input clk,
    input rst,
    input update,
    input [63:0] peak_in,
    output reg [6:0] bar_out
);

  integer idx;
  reg [6:0] highest_bit;

  always @(*) begin
    highest_bit = 0;
    for (idx = 0; idx < 64; idx = idx + 1) begin
      if (peak_in[idx]) highest_bit = idx[6:0];
    end
  end

  always @(posedge clk) begin
    if (rst) begin
      bar_out <= 0;
    end else if (update) begin
      bar_out <= highest_bit;
    end
  end

endmodule
