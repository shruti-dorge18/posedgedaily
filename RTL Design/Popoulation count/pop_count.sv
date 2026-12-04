// Counts the 1 bits in an 8-bit word. Combinational.
module pop_count (
  input  logic [7:0] d,
  output logic [3:0] count
);

  always_comb 
   begin
      count = 3'd0;
        for (int i = 0; i < 8; i++)
        count = count + d[i];
   end

endmodule

/*
8'b 10110110    ,hence d[0] = 1 , count=0 initially
count = 0 + 1 = 1
      = 1 + 0 = 1
      = 1 + 1 = 2
      = 2 + 1 = 3
      = 3 + 0 = 3
      = 3 + 1 = 4
      = 4 + 1 = 5
      = 5 + 0 = 5
final answer count=5    
*/