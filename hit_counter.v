
module hit_counter (
    input  wire       i_clk,
    input  wire       i_rst,
    input  wire       i_hit,
    input  wire       i_clear,
    output reg [15:0] o_hit_count
);

    always @(posedge i_clk) begin
        if (i_rst)
            o_hit_count <= 16'd0;
        else if (i_clear)
            o_hit_count <= 16'd0;
        else if (i_hit)
            o_hit_count <= o_hit_count + 1'b1;
    end

endmodule
