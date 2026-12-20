module data_generator (
    input  wire       i_clk,
    input  wire       i_rst,
    input  wire       i_tx_done,
    output reg  [15:0] o_data
);

    always @(posedge i_clk) begin
        if (i_rst)
            o_data <= 16'h0000;
        else if (i_tx_done) begin
            if (o_data == 16'h0428)
                o_data <= 16'h0000;
            else
                o_data <= o_data + 1'b1;
        end
    end

endmodule
