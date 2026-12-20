# Happy Birthday Detection System Using Verilog

## Project Description
The Happy Birthday Detection System is designed using Verilog HDL. It detects a specific birthday pattern from serial data and counts the number of times the pattern is detected.

## Birthday Pattern
- **Date of Birth:** April 28
- **Month (Binary):** `0100`
- **Date (Binary):** `11100`
- **Combined 9-bit Pattern:** `010011100`

## Project Modules
1. `data_generator.v` – Generates input data.
2. `transmitter.v` – Transmits data serially.
3. `birthday_detector.v` – Detects the birthday pattern.
4. `hit_counter.v` – Counts the number of detections.
5. `display_controller.v` – Controls the display update timing.
6. `bcd_to_7segment.v` – Converts BCD digits into seven-segment signals.
7. `binary_to_bcd.v` – Converts binary values into BCD format.
8. `top.v` – Connects all the modules.

## Tools Used
- Xilinx Vivado

## Project Working
The data generator produces data, and the transmitter sends it serially. The birthday detector checks the incoming serial data for the pattern `010011100`. Whenever the pattern is detected, the hit counter increments. The result is converted and displayed using a seven-segment display.

## Expected Output
The system detects the birthday pattern for **April 28** and displays the detection count.

## Project Status
RTL implementation and simulation are in progress. Simulation and hardware verification results will be added after testing.
