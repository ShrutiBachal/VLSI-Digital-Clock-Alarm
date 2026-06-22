# ⏰ VLSI-Based Digital Clock with Alarm Functionality

A Verilog-based Digital Clock with Alarm Functionality featuring **clock division, HH:MM:SS counters, alarm comparator logic, seven-segment display support, simulation verification using Icarus Verilog & GTKWave, and FPGA-ready architecture**.

---

# 📖 Overview

This project implements a **24-hour Digital Clock System** using Verilog HDL.

The clock continuously tracks:

* ⏱ Hours (0–23)
* ⏱ Minutes (0–59)
* ⏱ Seconds (0–59)

An alarm can be configured using:

* 🔔 Alarm Hour
* 🔔 Alarm Minute
* 🔔 Alarm Enable

When the current time matches the alarm time, an alarm output is generated that can drive an LED or buzzer on an FPGA board.

The project is fully simulation-ready using:

* 🛠 Icarus Verilog
* 📈 GTKWave

and can later be synthesized using FPGA tools such as Vivado.

---

# 🎯 Problem Statement

Digital clocks are one of the most common real-time embedded systems used in:

* ⌚ Smart Watches
* 🏭 Industrial Controllers
* 🚗 Automotive Systems
* 🏠 Home Automation Devices
* 📟 Embedded Monitoring Systems

The objective of this project is to design a complete digital clock using RTL design principles and verify its functionality through simulation.

---

# ✨ Features

✅ 24-Hour Clock Format

✅ Seconds Counter (0–59)

✅ Minutes Counter (0–59)

✅ Hours Counter (0–23)

✅ Alarm Enable/Disable

✅ Alarm Comparator Logic

✅ Alarm Output Signal

✅ Seven-Segment Decoder

✅ Modular RTL Design

✅ Simulation using Icarus Verilog

✅ Waveform Analysis using GTKWave

✅ FPGA Ready Architecture

---

# 🧠 VLSI Concepts Used

## ⏲ Clock Division

Converts high-frequency clock into a 1 Hz timing pulse.

## 🔄 Sequential Logic

Used for time counters.

## 📊 Register Transfer Level (RTL)

Entire design is written using synthesizable Verilog RTL.

## ⚖ Comparator Logic

Used for alarm matching.

## 📟 Seven-Segment Display Logic

Converts digits into display patterns.

## 🧪 Functional Verification

Verified through simulation and waveform analysis.

## ⚡ FPGA-Oriented Design

Can be synthesized and deployed on FPGA boards.

---

# 🏗 System Architecture

```text
Clock Input
     │
     ▼
Clock Divider
     │
     ▼
Seconds Counter
     │
     ▼
Minutes Counter
     │
     ▼
Hours Counter
     │
     ▼
Current Time Register
     │
     ├────────────► Seven Segment Decoder
     │
     ▼
Alarm Comparator
     │
     ▼
Alarm Output
     │
     ▼
LED / Buzzer
```

---

# ⏰ Time Format

| Parameter | Range  |
| --------- | ------ |
| Hours     | 0 – 23 |
| Minutes   | 0 – 59 |
| Seconds   | 0 – 59 |

Example:

```text
23:59:58
23:59:59
00:00:00
```

---

# 🚨 Alarm Logic

Alarm condition:

```verilog
(current_hour   == alarm_hour) &&
(current_minute == alarm_minute) &&
(alarm_enable)
```

When TRUE:

```text
alarm_output = 1
```

Otherwise:

```text
alarm_output = 0
```

---

# 🛠 Tools Used

| Tool              | Purpose                  |
| ----------------- | ------------------------ |
| Verilog HDL       | RTL Design               |
| SystemVerilog     | Testbench                |
| Icarus Verilog    | Compilation & Simulation |
| GTKWave           | Waveform Viewing         |
| GitHub            | Version Control          |
| Vivado (Optional) | FPGA Synthesis           |

---

# 📂 Project Structure

```text
VLSI-Digital-Clock-Alarm/
│
├── rtl/
│   ├── clock_divider.v
│   ├── seconds_counter.v
│   ├── minutes_counter.v
│   ├── hours_counter.v
│   ├── alarm_comparator.v
│   ├── seven_segment_decoder.v
│   └── digital_clock_alarm_top.v
│
├── tb/
│   └── tb_digital_clock_alarm.sv
│
├── constraints/
│   └── digital_clock_alarm.xdc
│
├── simulation/
│
├── waveforms/
│
├── reports/
│
├── images/
│
├── docs/
│
├── README.md
│
└── .gitignore
```

---

# 🚀 Getting Started

## 1️⃣ Clone Repository

```bash
git clone https://github.com/ShrutiBachal/VLSI-Digital-Clock-Alarm.git
```

```bash
cd VLSI-Digital-Clock-Alarm
```

---

# ▶️ Simulation Using Icarus Verilog

## Step 1: Compile Design

```bash
iverilog -g2012 -o simulation/alarm_sim ^
rtl/clock_divider.v ^
rtl/seconds_counter.v ^
rtl/minutes_counter.v ^
rtl/hours_counter.v ^
rtl/alarm_comparator.v ^
rtl/seven_segment_decoder.v ^
rtl/digital_clock_alarm_top.v ^
tb/tb_digital_clock_alarm.sv
```

### Linux/Mac

```bash
iverilog -g2012 -o simulation/alarm_sim \
rtl/*.v \
tb/tb_digital_clock_alarm.sv
```

---

## Step 2: Run Simulation

```bash
vvp simulation/alarm_sim
```

Expected Output:

```text
Simulation Started

00:00:00
00:00:01
00:00:02
...
```

---

## Step 3: Generate Waveform

Ensure the testbench contains:

```verilog
initial begin
    $dumpfile("waveform.vcd");
    $dumpvars(0, tb_digital_clock_alarm);
end
```

After running:

```bash
vvp simulation/alarm_sim
```

A waveform file is generated:

```text
waveform.vcd
```

---

## Step 4: Open GTKWave

```bash
gtkwave waveform.vcd
```

---

## Step 5: Add Signals

Add:

```text
clk
reset

current_hour
current_minute
current_second

alarm_output

tick_1hz
minute_tick
hour_tick
```

---

# 📈 Sample Waveform Verification

## Seconds Counter

```text
58
59
00
01
```

✅ Counter rollover verified

---

## Minute Rollover

```text
00:00:58
00:00:59
00:01:00
```

✅ Minute increment verified

---

## Hour Rollover

```text
00:59:58
00:59:59
01:00:00
```

✅ Hour increment verified

---

## Alarm Trigger

```text
Alarm Time = 00:01

Current Time = 00:01

alarm_output = 1
```

✅ Alarm functionality verified

---

# 📊 Expected Results

### Clock Functionality

✅ HH:MM:SS counting

### Minute Rollover

✅ 59 → 00

### Hour Rollover

✅ 23 → 00

### Alarm Logic

✅ Alarm activates when time matches

### Seven-Segment Decoder

✅ Correct segment patterns generated

---

# 📸 Screenshots

## Full Waveform

![Full Waveform](waveforms/full_waveform.png)

## Minute and Hour Rollover
![Time Roller](waveforms/hour_min_roller.png)

---

# 📑 FPGA Implementation (Optional)

The design can be synthesized on:

* 🔹 Basys 3
* 🔹 Nexys A7
* 🔹 Artix-7
* 🔹 Spartan-6
* 🔹 Cyclone IV

Required peripherals:

* Seven-Segment Display
* LEDs
* Push Buttons
* Buzzer

---

# 🚀 Future Improvements

🔔 Snooze Feature

🎛 Manual Time Setting

🎛 Manual Alarm Configuration

🕛 12-Hour / 24-Hour Mode

📟 Multiplexed Six-Digit Display

🔊 PWM Buzzer Generation

📡 UART-Based Configuration

🌐 IoT-Based Remote Monitoring

---

# 🎓 Learning Outcomes

By completing this project, you will learn:

✅ Verilog RTL Design

✅ Clock Divider Design

✅ Counter Architecture

✅ Sequential Logic Design

✅ Alarm Comparator Design

✅ Seven-Segment Display Interfacing

✅ Functional Verification

✅ Icarus Verilog Simulation

✅ GTKWave Analysis

✅ FPGA Design Flow

✅ GitHub Documentation Best Practices

---

# 👨‍💻 Author

**Shruti Bachal**

# ⭐ If you found this project useful, consider giving it a star on GitHub!
