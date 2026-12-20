
module birthday_detector (
    input  wire       i_clk,
    input  wire       i_rst,
    input  wire       i_serial_data,
    output reg        o_hit
);

    reg [8:0] shift_reg;

    always @(posedge i_clk) begin
        if (i_rst) begin
            shift_reg <= 9'b000000000;
            o_hit     <= 1'b0;
        end
        else begin
            shift_reg <= {i_serial_data, shift_reg[8:1]};

            if ({i_serial_data, shift_reg[8:1]} == 9'b010011100)
                o_hit <= 1'b1;
            else
                o_hit <= 1'b0;
        end
    end

endmodule
