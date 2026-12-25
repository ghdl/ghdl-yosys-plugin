#!/bin/sh

# The location of the assertions has to be available in yosys

topdir=../..
. $topdir/testenv.sh

run_yosys -q -p "ghdl --std=08 cnt.vhdl cnt.psl -e cnt; write_rtlil cnt.il"

for loc in cnt.vhdl:19 cnt.psl:3 cnt.psl:4 cnt.psl:5; do
  # Either as a string or (in recent versions of yosys) as a comment
  grep -qE "attribute .src (\"|.*# )$loc\\.[0-9]*\"?\$" cnt.il
done

rm -f cnt.il
clean
echo OK
