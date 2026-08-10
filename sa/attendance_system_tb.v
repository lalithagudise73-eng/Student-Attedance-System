```verilog
// Testbench for Student Attendance System

`timescale 1ns/1ps

module attendance_system_tb;

    reg clk;
    reg reset;
    reg [3:0] student_id;
    reg present;

    wire [3:0] attendance_count;
    wire already_marked;
    wire attendance_status;

    // Instantiate the DUT
    attendance_system DUT (
        .clk(clk),
        .reset(reset),
        .student_id(student_id),
        .present(present),
        .attendance_count(attendance_count),
        .already_marked(already_marked),
        .attendance_status(attendance_status)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin

        // Generate waveform
        $dumpfile("attendance.vcd");
        $dumpvars(0, attendance_system_tb);

        // Initial values
        clk = 0;
        reset = 1;
        student_id = 0;
        present = 0;

        // Reset system
        #10;
        reset = 0;

        // Student 1
        #10;
        student_id = 1;
        present = 1;

        // Student 2
        #10;
        student_id = 2;
        present = 1;

        // Student 3
        #10;
        student_id = 3;
        present = 1;

        // Student 2 again
        // Should not increase attendance count
        #10;
        student_id = 2;
        present = 1;

        // Student 4
        #10;
        student_id = 4;
        present = 1;

        // Stop attendance marking
        #10;
        present = 0;

        #20;

        $finish;
    end

    // Display simulation results
    initial begin
        $monitor(
            "Time=%0t | Student_ID=%0d | Present=%b | Count=%0d | Already_Marked=%b | Status=%b",
            $time,
            student_id,
            present,
            attendance_count,
            already_marked,
            attendance_status
        );
    end

endmodule
```
