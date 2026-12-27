#!/bin/sh

# A signal driven only by an inout port of a cell

topdir=../..
. $topdir/testenv.sh

run_yosys -q -p "ghdl --std=08 inout_only.vhdl -e inout_only; hierarchy -check -top inout_only"

clean
echo OK
