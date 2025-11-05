`timescale 1ns/1ps
module quad_tb;
  reg clk = 0;
  reg reset = 0;
  reg quadA = 0, quadB = 0;
  wire [7:0] count;

  // Instantiate the DUT
  quad uut(
    .clk(clk),
    .reset(reset),
    .quadA(quadA),
    .quadB(quadB),
    .count(count)
  );

  always #10 clk = ~clk;

  initial begin
    reset = 1; #25; reset = 0;
    quadA = 0; quadB = 0; #20;  // 00

    quadA = 1; #20;              // 10
    quadB = 1; #20;              // 11
    quadA = 0; #20;              // 01
    quadB = 0; #20;              // 00

    quadA = 1; #20;              // 10
    quadB = 1; #20;              // 11
    quadA = 0; #20;              // 01
    quadB = 0; #20;              // 00

    #50 $finish;
  end

  initial
    $monitor("t=%0t clk=%b quadA=%b quadB=%b count=%0d", $time, clk, quadA, quadB, count);

  initial begin
    $dumpfile("quad_wave.vcd");
    $dumpvars(0, quad_tb);
  end
endmodule

