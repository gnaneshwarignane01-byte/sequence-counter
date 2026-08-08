module sequence_counter (
    input clk,
    input reset,
    output reg [3:0] q
);

always @(posedge clk or posedge reset) begin
    if (reset)
        q <= 4'b0000;
    else begin
        case (q)
            4'b0000: q <= 4'b0011;
            4'b0011: q <= 4'b0110;
            4'b0110: q <= 4'b1001;
            4'b1001: q <= 4'b0000;
            default: q <= 4'b0000;
        endcase
    end
end

endmodule