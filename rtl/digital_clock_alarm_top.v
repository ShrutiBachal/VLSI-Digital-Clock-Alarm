//=====================================================
// digital_clock_alarm_top.v
// Top Module
//=====================================================

module digital_clock_alarm_top #(
    parameter CLK_FREQ = 50_000_000
)(
    input wire clk,
    input wire reset,

    input wire alarm_enable,

    input wire [4:0] alarm_hour,
    input wire [5:0] alarm_minute,

    output wire [4:0] current_hour,
    output wire [5:0] current_minute,
    output wire [5:0] current_second,

    output wire alarm_output
);

    wire tick_1hz;
    wire minute_tick;
    wire hour_tick;

    //------------------------------------------------
    // Clock Divider
    //------------------------------------------------

    clock_divider #(
        .CLK_FREQ(CLK_FREQ)
    ) u_divider (
        .clk(clk),
        .reset(reset),
        .tick_1hz(tick_1hz)
    );

    //------------------------------------------------
    // Seconds Counter
    //------------------------------------------------

    seconds_counter u_seconds (
        .clk(clk),
        .reset(reset),
        .tick_1hz(tick_1hz),
        .seconds(current_second),
        .minute_tick(minute_tick)
    );

    //------------------------------------------------
    // Minutes Counter
    //------------------------------------------------

    minutes_counter u_minutes (
        .clk(clk),
        .reset(reset),
        .minute_tick(minute_tick),
        .minutes(current_minute),
        .hour_tick(hour_tick)
    );

    //------------------------------------------------
    // Hours Counter
    //------------------------------------------------

    hours_counter u_hours (
        .clk(clk),
        .reset(reset),
        .hour_tick(hour_tick),
        .hours(current_hour)
    );

    //------------------------------------------------
    // Alarm Comparator
    //------------------------------------------------

    alarm_comparator u_alarm (
        .current_hour(current_hour),
        .current_minute(current_minute),

        .alarm_hour(alarm_hour),
        .alarm_minute(alarm_minute),

        .alarm_enable(alarm_enable),

        .alarm_out(alarm_output)
    );

endmodule