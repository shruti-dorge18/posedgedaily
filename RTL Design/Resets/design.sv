// Two flops that capture d on every rising edge of clk:
//   q_async: asynchronous reset, active low (rst_n)
//   q_sync:  synchronous reset, active high (srst)

module two_resets (
  input  logic clk,
  input  logic rst_n,   // asynchronous, active low: clears q_async at once
  input  logic srst,    // synchronous, active high: clears q_sync on a clock edge
  input  logic d,
  output logic q_async,
  output logic q_sync
);

  always_ff @(posedge clk,negedge rst_n) begin
    if (!rst_n) q_async <= 1'b0;
    else        q_async <= d;
  end

  always_ff @(posedge clk) begin
    if (srst) q_sync <= 1'b0;
    else       q_sync <= d;
  end

endmodule

/*
active low reset --> when reset=0 --> ff resets 
active high reset --> reset=1 --> ff resets

For synchronous, reset output would occur only until clk edge occurs
   asynchronous, when reset is set, the output immediately becomes 0
*/