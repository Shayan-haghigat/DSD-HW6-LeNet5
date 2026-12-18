`timescale 1ns/1ps
module g26_tb;
    reg [7:0] img [0:2303];
    reg [18431:0] image_flat;
    reg start;
    wire done;
    wire [5:0] row0, col0, row1, col1;
    wire signed [31:0] max0, max1;
    reg [1023:0] image_file;
    integer k;

    g26_conv dut (
        .image_flat(image_flat), .start(start), .done(done),
        .row0(row0), .col0(col0), .row1(row1), .col1(col1),
        .max0(max0), .max1(max1)
    );

    initial begin
        image_file = "input_48x48_test2.txt";
        if ($value$plusargs("IMAGE=%s", image_file))
            $display("Using image: %0s", image_file);
        else
            $display("Using default image: %0s", image_file);

        $readmemh(image_file, img);
        for (k = 0; k < 2304; k = k + 1)
            image_flat[(k*8) +: 8] = img[k];

        start = 1'b0;
        #10 start = 1'b1;
        #1;
        if (done !== 1'b1) begin
            $display("ERROR: convolution did not complete.");
            $finish;
        end

        $display("file=%0s coord0=(%0d,%0d) coord1=(%0d,%0d) score0=%0d score1=%0d",
                 image_file, row0, col0, row1, col1, max0, max1);
        $finish;
    end
endmodule
