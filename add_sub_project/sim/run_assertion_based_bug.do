# run_assertion_based_bug.do  --  Assertion-style testcase  [DESIGN WITH BUG INJECTED]
# Run from the sim folder:  Questa > File > Change Directory > sim,  then   do run_assertion_based_bug.do
# Bug-free version of the same testbench:   do run_assertion_based.do
# The DUT is compiled with +define+BUG (5th bit lost: no carry on ADD, no sign on SUB),
# so this testbench is expected to end with:  RESULT: TEST FAILED

if {[file exists work]} { vdel -lib work -all }
vlib work
vlog +define+BUG ../rtl/add_sub_4.v ../tb/tb_add_sub_assertion_based.v
vsim -onfinish stop work.tb_add_sub_assertion_based
run -all
quit -sim
