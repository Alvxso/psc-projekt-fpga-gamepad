
# Project Title

## 1. Project Information

| Parameter | Description |
|---|---|
| Author | Krystian Łuczyński |
| University | AGH University of Krakow |
| Course | Digital Systems Design |
| Academic Year | 2026/2027 |
| HDL | Verilog |
| Development Environment | AMD Vivado / Active-HDL |
| Hardware Platform | Spartan Edge Accelerator Board |
| FPGA Device | Spartan-7 XC7S15 |
| Project Status | In Progress |

## 2. Project Overview

The goal of this project is to design, simulate, and implement a synchronous digital game controller (gamepad) in Verilog on the **Spartan Edge Accelerator Board** (Xilinx Spartan-7 `xc7s15ftgb196-1`). The controller serves as a hardware input/feedback peripheral for the **Project_Gameboy** console running on a **NULA Max RP2350** microcontroller.

### Purpose and Expected Functionality

- **Button Input:** Reads 8 physical buttons (**A, B, Select, Start, Right, Left, Up, Down**), synchronizes them to the 100 MHz system clock (2-FF synchronizers), filters contact bounce, and packs them into an 8-bit bitmask (`btn_state[7:0]`).
- **Host Communication:** Transmits controller data to the NULA Max RP2350 over a 3.3 V wired serial interface (SPI / PISO / UART) managed by an FSM, with an option to extend to wireless via the onboard ESP32.
- **Haptic Feedback (Planned):** Generates a hardware PWM signal to drive an external haptic motor for vibration feedback.
- **Motion Input (Planned):** Reads data from the onboard accelerometer to provide tilt/motion input alongside standard buttons.

The design is written in strictly synchronous Verilog-2001, verified in **Aldec Active-HDL**, and synthesized in **AMD Vivado**.

## 3. Initial Requirements

### Functional Requirements

- [ ] Read 8 physical pushbuttons into an 8-bit bitmask (`btn_state[7:0]`) matching `InputManager` on RP2350.
- [ ] Synchronize all asynchronous inputs using 2-FF synchronizers and filter bounce (~20 ms) with parameterized debouncers.
- [ ] Transmit button state over a 3.3 V wired interface to the NULA Max RP2350.
- [ ] Drive a haptic feedback motor using a hardware PWM generator.
- [ ] Read data from the onboard accelerometer.

### Optional Features

- [ ] State-change trigger (`btn_changed`) for event-driven transmission.
- [ ] Wireless transmission via the onboard ESP32.
- [ ] Onboard LED indicators for button/status debugging.

### Technical Requirements

- **System clock frequency:** 100 MHz (single clock domain, synchronous reset)
- **Input interfaces:** 8× external pushbuttons (`LVCMOS33`), onboard accelerometer interface, host control lines
- **Output interfaces:** 3.3 V wired serial interface to NULA Max RP2350 (`LVCMOS33`, shared `GND`), PWM output for haptic motor
- **External peripherals:** 8× tactile switches, haptic motor (with driver), onboard accelerometer, NULA Max RP2350, onboard ESP32 & microSD (for `.bit` loading)
- **Other constraints:** Strictly synchronous Verilog-2001; parameterized counters for fast simulation in Active-HDL.

## 4. System Architecture

```text
[8× Buttons]       --> [input_core (sync_2ff + debouncer)] --\
                                                              +--> [tx_interface (FSM)] <--> [RP2350]
[Accelerometer]    --> [accel_ctrl] -------------------------/
                                                              \--> [pwm_haptic] --> [Haptic Motor]
