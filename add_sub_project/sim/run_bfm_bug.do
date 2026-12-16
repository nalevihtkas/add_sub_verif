# run_bfm_bug.do  --  Bus functional model + scoreboard + coverage  [DESIGN WITH BUG INJECTED]
# Run from the sim folder:  Questa > File > Change Directory > sim,  then   do run_bfm_bug.do
# Bug-free version of the same testbench:   do run_bfm.do
# The DUT is compiled with +define+BUG (5th bit lost: no carry on ADD, no sign on SUB),
# so this testbench is expected to end with:  RESULT: TEST FAILED

if {[file exists work]} { vdel -lib work -all }
vlib work
vlog +define+BUG ../rtl/add_sub_4.v ../tb/adder_subtractor_bfm.v ../tb/adder_subtractor_testbench.v
vsim -onfinish stop work.adder_subtractor_testbench
run -all
quit -sim
