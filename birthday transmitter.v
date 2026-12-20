module birthday_transmitter (
    input wire i_clk,
    input wire i_rst,
    input wire i_tx_ena_n,
    output reg o_serial_data
);

    reg [9:0] data_counter;
    reg [9:0] shift_reg;
    reg [3:0] bit_count;
    reg active;

    always @(posedge i_clk) begin
        if (i_rst) begin
            data_counter <= 10'd0;
            shift_reg    <= 10'd0;
            bit_count    <= 4'd0;
            active       <= 1'b0;
            o_serial_data <= 1'b0;
        end
        else begin

            // Start a new transmission
            if (!active && !i_tx_ena_n) begin
                shift_reg <= data_counter;
                bit_count <= 4'd0;
                active <= 1'b1;
            end

            // Transmit one bit per clock
            else if (active && !i_tx_ena_n) begin

                o_serial_data <= shift_reg[0];

                shift_reg <= {1'b0, shift_reg[9:1]};

                if (bit_count == 4'd9) begin
                    bit_count <= 4'd0;
                    active <= 1'b0;

                    // Increment after 10 bits
                    data_counter <= data_counter + 1'b1;
                end
                else begin
                    bit_count <= bit_count + 1'b1;
                end
            end
        end
    end

endmodule
