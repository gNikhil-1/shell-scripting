#!/bin/bash
f="students.csv"
if [ ! -f "$f" ]; then
 echo "Error: File '$f' does not exist."
 exit 1
fi
t=$(wc -l < "$f")
echo "Total number of lines: $t"
cse=$(grep -cw "CSE" "$f")
echo "Number of students in CSE department: $cse"
ee=$(grep -cw "EE" "$f")
echo "Number of students in EE department: $ee"
echo "Analysis Completed"
