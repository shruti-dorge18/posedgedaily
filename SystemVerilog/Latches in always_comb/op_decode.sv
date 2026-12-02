// Combinational command decoder.
module op_decode (
  input  logic [2:0] op,
  output logic       rd_en,
  output logic       wr_en,
  output logic       ack,
  output logic       err
);  
  always_comb
   begin
    rd_en=0 ; wr_en=0; ack=0; err=0;
  
    case (op)     
      3'b001: rd_en=1 ; 
      3'b010: wr_en=1; 
      3'b011: begin rd_en=1 ; ack=1; end
      3'b100: begin wr_en=1 ; ack=1;  end
      3'b101,3'b110,3'b111 : err=1;  // OR default : err=1;
    endcase

  end
endmodule