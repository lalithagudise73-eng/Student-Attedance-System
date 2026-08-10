```verilog
// Student Attendance System
// Verilog HDL

module attendance_system (
    input clk,
    input reset,
    input [3:0] student_id,
    input present,

    output reg [3:0] attendance_count,
    output reg already_marked,
    output reg attendance_status
);

    // Attendance memory for 16 students
    reg [15:0] attendance;

    integer i;

    always @(posedge clk or posedge reset) begin

        if (reset) begin
            attendance <= 16'b0;
            attendance_count <= 4'b0;
            already_marked <= 1'b0;
            attendance_status <= 1'b0;
        end

        else begin

            // Default values
            already_marked <= 1'b0;
            attendance_status <= attendance[student_id];

            if (present) begin

                // Check whether attendance is already marked
                if (attendance[student_id] == 1'b1) begin
                    already_marked <= 1'b1;
                    attendance_status <= 1'b1;
                end

                else begin
                    // Mark student as present
                    attendance[student_id] <= 1'b1;

                    // Increase attendance count
                    attendance_count <= attendance_count + 1'b1;

                    attendance_status <= 1'b1;
                    already_marked <= 1'b0;
                end
            end
        end
    end

endmodule
```
