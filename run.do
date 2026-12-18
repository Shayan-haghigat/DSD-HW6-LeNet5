
transcript on

if {[file exists work]} {
    vdel -lib work -all
}

vlib work
vmap work work

vlog g26_conv.v
vlog g26_tb.v

vsim work.g26_tb

run -all

