module peak_hold #(
    parameter logic [63:0] DECAY = 64'd50000000
) (
    input clk,
    input rst,
    input update,
    input signed [63:0] power_in,
    output reg [63:0] peak
);

  always @(posedge clk) begin
    if (rst) begin
      peak <= 0;
    end else if (update) begin
      if (power_in > peak) begin
        peak <= power_in;
      end else if (peak > DECAY) begin
        peak <= peak - DECAY;
      end else begin
        peak <= 0;
      end
    end
  end

endmodule
