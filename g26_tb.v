`timescale 1ns/1ps
// ============================================================================
// Testbench for Group 26 (digits 6 and 7)
//
// Usage with Icarus Verilog (iverilog):
//   1. Compile:
//        iverilog -o g26_sim g26_conv.v g26_tb.v
//   2. Run all tests (base image + all 20 tests in students/tests_g26/):
//        vvp g26_sim
//   3. Or run a single image:
//        vvp g26_sim +IMAGE=students/tests_g26/g26_L1_001.txt
// ============================================================================

module g26_tb;
    reg  [7:0]          img [0:2303];
    reg  [18431:0]      image_flat;
    reg                 start;
    wire                done;
    wire [5:0]          row0, col0, row1, col1;
    wire signed [31:0]  max0, max1;
    reg  [1023:0]       image_file;
    integer             k;

    g26_conv dut (
        .image_flat(image_flat),
        .start(start),
        .done(done),
        .row0(row0),
        .col0(col0),
        .row1(row1),
        .col1(col1),
        .max0(max0),
        .max1(max1)
    );

    task run_image;
        input [1023:0] filepath;
        input [255:0]  display_name;
        begin
            $readmemh(filepath, img);
            for (k = 0; k < 2304; k = k + 1)
                image_flat[(k*8) +: 8] = img[k];

            start = 1'b0;
            #5 start = 1'b1;
            #5;
            if (done !== 1'b1) begin
                $display("ERROR: convolution did not complete for %0s", display_name);
                $finish;
            end

            $display("file=%0s coord0=(%0d,%0d) coord1=(%0d,%0d)",
                     display_name, row0, col0, row1, col1);

            start = 1'b0;
            #5;
        end
    endtask

    initial begin
        start = 1'b0;
        image_flat = 18432'd0;

        if ($value$plusargs("IMAGE=%s", image_file)) begin
            run_image(image_file, image_file);
        end else begin
            // Base image
            run_image("input_48x48_spaced.txt", "input_48x48_spaced.txt");

            // Group 26 test suite (Levels 1-4)
            run_image("students/tests_g26/g26_L1_001.txt", "g26_L1_001.txt");
            run_image("students/tests_g26/g26_L1_002.txt", "g26_L1_002.txt");
            run_image("students/tests_g26/g26_L1_003.txt", "g26_L1_003.txt");
            run_image("students/tests_g26/g26_L1_004.txt", "g26_L1_004.txt");
            run_image("students/tests_g26/g26_L1_005.txt", "g26_L1_005.txt");

            run_image("students/tests_g26/g26_L2_001.txt", "g26_L2_001.txt");
            run_image("students/tests_g26/g26_L2_002.txt", "g26_L2_002.txt");
            run_image("students/tests_g26/g26_L2_003.txt", "g26_L2_003.txt");
            run_image("students/tests_g26/g26_L2_004.txt", "g26_L2_004.txt");
            run_image("students/tests_g26/g26_L2_005.txt", "g26_L2_005.txt");

            run_image("students/tests_g26/g26_L3_001.txt", "g26_L3_001.txt");
            run_image("students/tests_g26/g26_L3_002.txt", "g26_L3_002.txt");
            run_image("students/tests_g26/g26_L3_003.txt", "g26_L3_003.txt");
            run_image("students/tests_g26/g26_L3_004.txt", "g26_L3_004.txt");
            run_image("students/tests_g26/g26_L3_005.txt", "g26_L3_005.txt");

            run_image("students/tests_g26/g26_L4_001.txt", "g26_L4_001.txt");
            run_image("students/tests_g26/g26_L4_002.txt", "g26_L4_002.txt");
            run_image("students/tests_g26/g26_L4_003.txt", "g26_L4_003.txt");
            run_image("students/tests_g26/g26_L4_004.txt", "g26_L4_004.txt");
            run_image("students/tests_g26/g26_L4_005.txt", "g26_L4_005.txt");
        end

        $finish;
    end
endmodule
