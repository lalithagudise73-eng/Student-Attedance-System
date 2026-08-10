# Student Attendance System

## 📌 Project Overview

The **Student Attendance System** is a digital system designed using **Verilog HDL** to record and monitor student attendance.

The system takes a student ID and an attendance input. When the attendance input is enabled, the corresponding student's attendance status is recorded.

This project demonstrates the design and simulation of a simple digital attendance management system.

## 🎯 Objectives

* Record student attendance digitally.
* Identify students using student IDs.
* Prevent unnecessary repeated attendance during the same session.
* Display the attendance status.
* Design the system using Verilog HDL.
* Verify the design using a Verilog testbench.

## 🛠️ Technologies Used

* Verilog HDL
* VS Code
* Icarus Verilog
* GTKWave
* Git
* GitHub

## ⚙️ Inputs

| Input        | Description               |
| ------------ | ------------------------- |
| `clk`        | Clock signal              |
| `reset`      | Resets attendance records |
| `student_id` | ID of the student         |
| `present`    | Attendance input          |

## 📤 Outputs

| Output              | Description                                       |
| ------------------- | ------------------------------------------------- |
| `attendance_count`  | Number of students present                        |
| `already_marked`    | Indicates whether attendance was already recorded |
| `attendance_status` | Current student's attendance status               |

## 🔄 Working

1. Apply the reset signal to clear all attendance records.
2. Provide the student ID.
3. Set `present = 1` to mark the student as present.
4. The system checks whether the student has already been marked.
5. If the student is not already marked, attendance is recorded.
6. The attendance count is increased.
7. If the same student is entered again, the count does not increase.

## 🧪 Simulation

The testbench applies different student IDs and attendance conditions to verify the system.

Example:

| Time   | Student ID | Present | Attendance Count |
| ------ | ---------: | ------: | ---------------: |
| 20 ns  |          1 |       1 |                1 |
| 40 ns  |          2 |       1 |                2 |
| 60 ns  |          3 |       1 |                3 |
| 80 ns  |          2 |       1 |                3 |
| 100 ns |          4 |       1 |                4 |

The second entry for Student ID 2 is ignored because attendance was already recorded.

## ▶️ Simulation Commands

Using Icarus Verilog:

```bash
iverilog -o attendance_sim attendance_system.v attendance_system_tb.v
vvp attendance_sim
```

To view the waveform:

```bash
gtkwave attendance.vcd
```

## 📊 Expected Result

The simulation verifies that:

* Attendance is successfully recorded.
* Each student can be marked only once.
* Duplicate attendance does not increase the count.
* Reset clears all attendance records.

## 🚀 Future Improvements

* Add RFID-based student identification.
* Add a larger student database.
* Add LCD/LED display.
* Add date and time recording.
* Connect the design to an FPGA board.
* Add percentage attendance calculation.

## 👩‍💻 Author

**Student Attendance System – Verilog HDL Project**
