`timescale 1ns / 1ns
module bar_scaler_tb;

  reg clk = 0;
  reg rst = 1;
  reg update = 0;
  reg [63:0] peak_in;
  wire [6:0] bar_out;

  bar_scaler #(
      .MAX_BAR(63)
  ) dut (
      .clk(clk),
      .rst(rst),
      .update(update),
      .peak_in(peak_in),
      .bar_out(bar_out)
  );

  always #10 clk = ~clk;

  task automatic feed_and_print;
    input [63:0] value;
    begin
      peak_in = value;
      update  = 1;
      #20;
      update = 0;
      #20;
      $display("peak_in=%0d \t-> bar_out=%0d", value, bar_out);
    end
  endtask

  initial begin
    $dumpfile("bar_scaler_tb.vcd");
    $dumpvars(0, bar_scaler_tb);

    rst = 1;
    #40 rst = 0;

    feed_and_print(64'd0);  // silence
    feed_and_print(64'd50000000);  // quiet band, ~50M
    feed_and_print(64'd800000000);  // moderate hit, ~800M
    feed_and_print(64'd8392700);  // very quiet band5 reading
    feed_and_print(64'd646406283519);  // band6, ~646B
    feed_and_print(64'd18192351710476);  // band4, ~18T (loud mid)
    feed_and_print(64'd11223314755442520);  // band1, ~11 quadrillion (huge)
    feed_and_print(64'd999999999999999999);

    $finish;
  end

endmodule
