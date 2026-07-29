module peak_hold #(
    parameter logic [63:0] DECAY = 64'd50000000
) (
    input clk,
    input rst,
    input update,
    input signed [63:0] power_in,
    output reg [63:0] peak
);

  wire [63:0] abs_power = power_in[63] ? (~power_in + 1) : power_in;

  always @(posedge clk) begin
    if (rst) begin
      peak <= 0;
    end else if (update) begin
      if (abs_power > peak) begin
        peak <= abs_power;
      end else if (peak > DECAY) begin
        peak <= peak - DECAY;
      end else begin
        peak <= 0;
      end
    end
  end

endmodule
