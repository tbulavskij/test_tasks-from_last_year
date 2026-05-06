.PHONY: build, run, gui, clean, check

d_work := $(shell pwd)
d_build := $(d_work)/build

export W_DIR = $(d_work)

build:
	vlog -f $(d_work)/file_list.f -work $(d_build) -cover bcestf -covercells

run:
	vsim build.top -c -do "run -all; exit;" +UVM_TESTNAME=fulladder_test

gui:
	vsim build.top +UVM_TESTNAME=fulladder_test -voptargs="+acc"	-coverage

clean:
	rm -rf $(d_build)
	rm -f $(d_work)/transcript
	rm -f $(d_work)/vsim_stacktrace.vstf

check:
	vsim -view vsim.wlf
	add wave -position insertpoint sim:/top/_if/*
	run -all
