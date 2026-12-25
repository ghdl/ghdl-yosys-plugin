#!/bin/sh

topdir=../..
. $topdir/testenv.sh

run_yosys -p 'ghdl -read sub.vhdl; read_verilog -formal top.v; hierarchy -check -top top; proc; flatten; async2sync; chformal -lower; sat -verify -prove-asserts -show-ports top'

echo OK
