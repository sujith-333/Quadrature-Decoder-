`timescale 1ns/1ps
module quad(
  input clk,
  input reset,
  input quadA,
  input quadB,
  output reg [7:0] count
);

reg quadA_delayed, quadB_delayed;
always @(posedge clk) begin
  quadA_delayed <= quadA;
  quadB_delayed <= quadB;
end

wire count_enable = (quadA ^ quadA_delayed) | (quadB ^ quadB_delayed);
wire count_direction = quadA ^ quadB_delayed;

always @(posedge clk or posedge reset) begin
  if (reset)
    count <= 8'b0;
  else if (count_enable) begin
    if (count_direction) count <= count + 1;
    else count <= count - 1;
  end
end

endmodule


