# FPGA-Based Tilt Detection and Alarm System
##
You can visit my YT channel for further info on this project: [@ipokrAt koçak](https://www.youtube.com/@ipek__ko%C3%A7ak)
## Overview

This project implements an FPGA-based tilt detection and alarm system using VHDL on a Basys 3 development board.

The system monitors a tilt sensor and activates an alarm when a tilt condition remains active for approximately 3 seconds. It also provides visual feedback through a four-digit seven-segment display, an LCD module, LEDs, a buzzer, and a servo motor.

The design is implemented using modular VHDL components, with each module responsible for a specific function.

## Features

- Tilt detection using a digital tilt sensor.
- 3-second delay before triggering the alarm.
- Finite State Machine (FSM) for system control.
- LED and buzzer activation in the alert state.
- Four-digit seven-segment display for event counting.
- LCD status indication based on tilt detection.
- Servo motor control using PWM signals.
- Modular architecture with independent VHDL modules.

## System Architecture

The system consists of the following modules:

| Module | Description |
|---|---|
| `top_system` | Top-level module connecting all components. |
| `clock_divider` | Generates a 1 Hz timing pulse from the FPGA clock. |
| `counter_3s` | Counts three timing pulses while tilt is active. |
| `FSM` | Controls NORMAL, CHECKING, and ALERT states. |
| `seven_segment_driver` | Displays the number of detected events. |
| `lcd` | Initializes and controls the LCD in 4-bit mode. |
| `servo` | Generates PWM signals to control servo position. |

## System Operation

The system operates through three main states:

### 1. NORMAL
- The system continuously monitors the tilt sensor.
- LED and buzzer remain inactive.
- The event counter is reset when no tilt is detected.

### 2. CHECKING
- When tilt is detected, the FSM enters the CHECKING state.
- The counter starts counting three 1-second timing pulses.
- If the tilt condition disappears before the countdown finishes, the system returns to NORMAL.
- If the tilt condition remains active for approximately 3 seconds, the alert is triggered.

### 3. ALERT
- The LED is activated.
- The buzzer is activated.
- The seven-segment display increments the event counter.
- The servo motor moves to its predefined alert position.
- The system remains in ALERT until the tilt condition disappears.

## Hardware Components

- Digilent Basys 3 FPGA Development Board
- Digital Tilt Sensor
- Servo Motor
- Buzzer
- LEDs
- 16x2 LCD Module (4-bit interface)

## Clock and Timing

The design uses the 100 MHz clock available on the Basys 3 board.

The clock divider generates a timing pulse every 100 million clock cycles:

\[
f_{tick} = \frac{100\,MHz}{100\,000\,000} = 1\,Hz
\]

The counter uses these pulses to detect a sustained tilt condition over approximately 3 seconds.

The servo motor operates with a 20 ms PWM period (50 Hz).

## Servo Control

The servo position is controlled by changing the PWM pulse width.

| Position | Pulse Width |
|---|---|
| 0° | 1 ms |
| 180° | 2 ms |

The servo moves to the alert position after the 3-second detection period and returns to its initial position when the tilt condition is cleared.

## Repository Structure

```text
FPGA-Tilt-Detection-System/
│
├── src/
│   ├── top_system.vhd
│   ├── clock_divider.vhd
│   ├── counter_3s.vhd
│   ├── FSM.vhd
│   ├── seven_segment_driver.vhd
│   ├── lcd.vhd
│   └── servo.vhd
│
├── constraints/
│   └── Basys3_Master.xdc
│
├── images/
│   ├── project_setup.jpg
│   └── system_demo.jpg
│
└── README.md
```

## Implementation

The project is developed using:

- VHDL
- Xilinx Vivado
- Digilent Basys 3 FPGA

Each functional block is implemented as an independent VHDL entity and connected through the top-level module.

## Future Improvements

- Implement sensor debouncing and noise filtering.
- Add adjustable tilt detection duration.
- Improve servo position calibration.
- Add a reset mechanism for the event counter.
- Implement more detailed LCD status messages.
- Develop a dedicated testbench for each module.

## Author

Bilkent University – Electrical and Electronics Engineering

**Project:** FPGA-Based Tilt Detection and Alarm System
