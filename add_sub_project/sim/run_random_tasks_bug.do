# run_random_tasks_bug.do  --  Random task-based self-check  [DESIGN WITH BUG INJECTED]
# Run from the sim folder:  Questa > File > Change Directory > sim,  then   do run_random_tasks_bug.do
# Bug-free version of the same testbench:   do run_random_tasks.do
# The DUT is compiled with +define+BUG (5th bit lost: no carry on ADD, no sign on SUB),
# so this testbench is expected to end with:  RESULT: TEST FAILED

if {[file exists work]} { vdel -lib work -all }
vlib work
vlog +define+BUG ../rtl/add_sub_4.v ../tb/tb_add_sub_4_random.v
vsim -onfinish stop work.tb_add_sub_4_random
run -all
quit -sim
