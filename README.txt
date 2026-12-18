HW6 - Digital Systems Design - Group 26
========================================

Target digits
-------------
The assignment maps group 26 to digits 6 and 7 (last digit, then next digit).
coord0 is digit 6; coord1 is digit 7.

Files
-----
g26_conv.v : convolution/correlation engine with two 12x12 signed filters.
g26_tb.v   : testbench; loads a 48x48 hexadecimal image using $readmemh.
run.do     : ModelSim/Questa batch script (Verilog-2001).
input_48x48_spaced.txt : supplied base image.

Run in ModelSim
---------------
1. Put all four files in the same working directory.
2. Open that directory as the ModelSim current directory.
3. In the Transcript, run:
       do run.do

Run another image
-----------------
From the ModelSim Transcript:
       vsim -c work.g26_tb +IMAGE=path/to/your_image.txt
       run -all
or change the IMAGE plusarg in the launch command. Each run processes one file.
The testbench defaults to input_48x48_spaced.txt.

Filter details and limitations
------------------------------
- Pixels are inverted as required: x = 255 - pixel.
- Each filter is 12x12. The two signed templates were extracted from the
  supplied base image around its visible 6 and 7. +1 denotes a stroke pixel
  in the inverted image (threshold 35); -1 denotes expected background.
- Every valid window is evaluated (37x37 output positions). The maximum
  response is selected, then the centre is reported at top-left + (6,6).
- This is a simulation-only implementation and uses integer multiply-accumulate.

Important:
The PDF refers to a separate folder of group test images, but that folder was
not among the uploaded files. Therefore the supplied base image can be run
with this package, but performance on the unseen test images has not been
verified. These filters are template-based and may need tuning if the test
images differ significantly in handwriting, scale, or stroke thickness.
