// Several generics: each value has to go to its own generic
module top(input [7:0] a, output [7:0] y, input [3:0] b, output [3:0] z);
  calc #(.width(8), .inc(7), .dec(2)) u1 (.a(a), .y(y));
  calc #(.dec(1), .inc(4), .width(4)) u2 (.a(b), .y(z));

  always @* begin
    assert (y == a + 8'd5);
    assert (z == b + 4'd3);
  end
endmodule
