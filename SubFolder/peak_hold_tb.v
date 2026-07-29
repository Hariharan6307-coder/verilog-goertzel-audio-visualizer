`timescale 1ns / 1ns

module peak_hold_tb;

  reg clk = 0;
  reg rst = 0;
  reg update = 0;
  reg signed [63:0] power_in;
  wire [63:0] peak;

  peak_hold #(
      .DECAY(64'd50000000)
  ) dut (
      .clk(clk),
      .rst(rst),
      .update(update),
      .power_in(power_in),
      .peak(peak)
  );

  always #10 clk = ~clk;

  integer i;
  integer bar_len;
  integer j;

  task automatic print_bar;
    input [63:0] value;
    begin
      bar_len = value / 20000000;
      if (bar_len > 40) bar_len = 40;

      $write("peak=%0d\t[", value);
      for (j = 0; j < bar_len; j = j + 1) begin
        $write("#");
      end
      $display("]");
    end
  endtask
  ;

  initial begin
    $dumpfile("peak_hold_tb.vcd");
    $dumpvars(0, peak_hold_tb);

    rst = 1;
    #40 rst = 0;

    for (i = 0; i < 3; i = i + 1) begin
      power_in = 64'd800000000;
      update   = 1;
      #20;
      update = 0;
      #20;
      print_bar(peak);
    end

    for (i = 0; i < 20; i = i + 1) begin
      power_in = 64'd0;
      update   = 1;
      #20;
      update = 0;
      #20;
      print_bar(peak);
    end
    $finish;
  end

endmodule
