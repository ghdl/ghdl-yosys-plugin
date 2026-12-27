#!/bin/sh

topdir=../..
. $topdir/testenv.sh

# Flatten failed: Cell port open_top.one.pad is driving constant bits
run_yosys -q -p "ghdl inout_open.vhdl -e open_top; \
  hierarchy -check -top open_top; proc; flatten; tribuf -logic; opt; \
  check -assert; \
  select -assert-none t:\$tribuf; \
  sat -verify -set value 1 -prove first 2; \
  sat -verify -set enable 1 -set value 1 -prove second 2"

echo OK
