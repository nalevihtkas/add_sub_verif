# run_golden_model_bug.do  --  Golden reference model  [DESIGN WITH BUG INJECTED]
# Run from the sim folder:  Questa > File > Change Directory > sim,  then   do run_golden_model_bug.do
# Bug-free version of the same testbench:   do run_golden_model.do
# The DUT is compiled with +define+BUG (5th bit lost: no carry on ADD, no sign on SUB),
# so this testbench is expected to end with:  RESULT: TEST FAILED

if {[file exists work]} { vdel -lib work -all }
vlib work
vlog +define+BUG ../rtl/add_sub_4.v ../tb/add_sub_4_ref.v ../tb/tb_add_sub_golden_model.v
vsim -onfinish stop work.tb_add_sub_golden_model
run -all
quit -sim
