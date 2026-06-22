`timescale 1ns/1ps

module tb_digital_clock_alarm;

    reg clk;
    reg reset;

    reg alarm_enable;

    reg [4:0] alarm_hour;
    reg [5:0] alarm_minute;

    wire [4:0] current_hour;
    wire [5:0] current_minute;
    wire [5:0] current_second;

    wire alarm_output;

    //--------------------------------------------------
    // DUT
    //--------------------------------------------------

    digital_clock_alarm_top #(
        .CLK_FREQ(10)
    ) dut (
        .clk(clk),
        .reset(reset),

        .alarm_enable(alarm_enable),

        .alarm_hour(alarm_hour),
        .alarm_minute(alarm_minute),

        .current_hour(current_hour),
        .current_minute(current_minute),
        .current_second(current_second),

        .alarm_output(alarm_output)
    );

    //--------------------------------------------------
    // Clock Generation
    //--------------------------------------------------

    initial
    begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    //--------------------------------------------------
    // Reset Test
    //--------------------------------------------------

    initial
    begin
        reset = 1;
        alarm_enable = 0;

        alarm_hour = 0;
        alarm_minute = 1;

        #50;
        reset = 0;
    end

    //--------------------------------------------------
    // Alarm Enable Test
    //--------------------------------------------------

    initial
    begin
        #100;

        alarm_enable = 1;

        #5000;

        alarm_enable = 0;

        #500;

        $finish;
    end

    //--------------------------------------------------
    // Monitor
    //--------------------------------------------------

    initial
    begin

        $display("Time Simulation Started");

        $monitor(
            "T=%0t | %0d:%0d:%0d | Alarm=%b",
            $time,
            current_hour,
            current_minute,
            current_second,
            alarm_output
        );

    end

    initial begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, tb_digital_clock_alarm);
    end

endmodule