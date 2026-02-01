# UART APB FIFO

## Overview
This project implements a **UART (Universal Asynchronous Receiver Transmitter)**
with an **APB (Advanced Peripheral Bus)** interface and **FIFO buffering** using
**Verilog HDL**. The design enables reliable serial communication between a
processor and external devices through a standard APB-based memory-mapped
interface.

---

## Motivation
In basic UART designs, data loss can occur when the processor or peripheral
cannot respond at the required baud rate. By integrating **FIFO buffers** and an
**APB interface**, this project:
- Improves data reliability
- Decouples processor speed from UART baud rate
- Enables smooth and efficient data transfer

---

## System Architecture
The system consists of:
- **APB Interface** – Provides processor access to UART control and data registers  
- **UART Transmitter (TX)** – Converts parallel data into serial format  
- **UART Receiver (RX)** – Converts serial data into parallel format  
- **FIFO Buffers** – Store transmit and receive data temporarily  

Data Flow:
Processor ⇄ APB ⇄ UART ⇄ Serial Line
↑
FIFO

---

## Features
- APB-compliant peripheral interface
- UART transmit and receive functionality
- FIFO-based buffering for TX and RX
- Reduced data loss and improved throughput
- Modular and scalable Verilog design

---

## Files Included
- `uart_tx.v` – UART transmitter module  
- `uart_rx.v` – UART receiver module  
- `fifo.v` – FIFO buffer implementation  
- `apb_uart.v` – APB interface logic  
- `tb_uart_apb_fifo.v` – Testbench for verification  
- Waveform screenshots / reports (if included)  
- Vivado project files (`.xpr`, `.srcs`) – optional  

---

## Tools Used
- Verilog HDL  
- Xilinx Vivado  
- Git & GitHub  

---

## Simulation & Verification
- APB read and write operations verified
- UART transmit and receive tested
- FIFO full and empty conditions validated
- Waveforms analyzed using Vivado simulator

---

## Applications
- Embedded systems
- SoC peripherals
- Serial communication interfaces
- RISC-V and ARM-based processor systems

---

## Conclusion
The **UART APB FIFO** project demonstrates an efficient and reliable serial
communication system by combining UART, FIFO buffering, and a standardized APB
bus interface suitable for modern SoC designs.

---

## Author
**Aashi Awasthi**  


