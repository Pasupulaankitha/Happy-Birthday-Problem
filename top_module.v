module top (
    input  wire        i_clk,
    input  wire        i_rst,
    input  wire        i_tx_ena_n,
    output wire [34:0] o_hit_count,
    output wire        o_hit_count_valid
);

    wire [9:0]  data;
    wire        tx_serial;
    wire        tx_done;
    wire        birthday_hit;

    wire [15:0] hit_count;
    wire [15:0] display_count;
    wire        clear_count;

    wire [19:0] bcd;

    data_generator u_data_generator (
        .i_clk(i_clk),
        .i_rst(i_rst),
        .i_tx_done(tx_done),
        .o_data(data)
    );

    transmitter u_transmitter (
        .i_clk(i_clk),
        .i_rst(i_rst),
        .i_tx_ena_n(i_tx_ena_n),
        .i_data(data),
        .o_tx_serial(tx_serial),
        .o_tx_done(tx_done)
    );

    birthday_detector u_birthday_detector (
        .i_clk(i_clk),
        .i_rst(i_rst),
        .i_data(tx_serial),
        .o_hit(birthday_hit)
    );

    hit_counter u_hit_counter (
        .i_clk(i_clk),
        .i_rst(i_rst),
        .i_hit(birthday_hit),
        .i_clear(clear_count),
        .o_hit_count(hit_count)
    );

    display_controller u_display_controller (
        .i_clk(i_clk),
        .i_rst(i_rst),
        .i_hit_count(hit_count),
        .o_display_count(display_count),
        .o_hit_count_valid(o_hit_count_valid),
        .o_clear(clear_count)
    );

    binary_to_bcd u_binary_to_bcd (
        .i_binary(display_count),
        .o_bcd(bcd)
    );

    bcd_to_7segment u_seg0 (
        .i_bcd(bcd[3:0]),
        .o_seg(o_hit_count[6:0])
    );

    bcd_to_7segment u_seg1 (
        .i_bcd(bcd[7:4]),
        .o_seg(o_hit_count[13:7])
    );

    bcd_to_7segment u_seg2 (
        .i_bcd(bcd[11:8]),
        .o_seg(o_hit_count[20:14])
    );

    bcd_to_7segment u_seg3 (
        .i_bcd(bcd[15:12]),
        .o_seg(o_hit_count[27:21])
    );

    bcd_to_7segment u_seg4 (
        .i_bcd(bcd[19:16]),
        .o_seg(o_hit_count[34:28])
    );

endmodule
