#!/bin/bash

echo "Hello"
directory=$1
if [ -d "$directory" ]
then
 echo "directory exists"
 ls $directory | wc -l
 du -sh $directory
 ls -rtl $directory
 echo "Analysis Completed"
else
 echo "directory does not exist"
fi
