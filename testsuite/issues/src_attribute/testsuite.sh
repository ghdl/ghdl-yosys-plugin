#!/bin/sh

topdir=../..
. $topdir/testenv.sh

run_yosys -q -p "ghdl --std=08 src_attribute.vhdl -e; write_rtlil src.il; write_vhdl src.out"

#  Both attributes are kept (src can be written as a comment).
grep -q "attribute .keep" src.il
grep -q "my_file.x:12.5" src.il
grep -q "keep" src.out
grep -q "my_file.x:12.5" src.out

rm -f src.il src.out
echo OK
