#!/bin/sh

# The cells, the signals and the memories have the location of their source

topdir=../..
. $topdir/testenv.sh

run_yosys -q -p "ghdl --std=08 ent.vhdl -e; write_rtlil ent.il"

# Check that the object described by $2 has the source line $1.  The location
# is either a string or (in recent versions of yosys) a comment.
check_loc ()
{
  grep -E -B 4 "^  $2" ent.il | grep -qE "attribute .src (\"|.*# )ent.vhdl:$1\\.[0-9]*\"?\$"
}

check_loc 16 'wire .*\\cnt$'
check_loc 18 'wire .*\\nxt$'
check_loc 20 'cell \$add '
check_loc 24 'cell \$pmux '
check_loc 26 'cell \$and '
check_loc 27 'cell \$sub '
check_loc 33 'cell \$dff '
check_loc 36 'cell \$gt '
check_loc 40 'cell \$memwr_v2 '
check_loc 45 'cell \$memrd_v2 '
# Both cells of the nand
check_loc 47 'cell \$and '
check_loc 47 'cell \$not '

# All the cells have a location
test $(grep -c '^  cell ' ent.il) -eq $(grep -B 1 '^  cell ' ent.il | grep -c 'attribute .src')

rm -f ent.il
clean
echo OK
