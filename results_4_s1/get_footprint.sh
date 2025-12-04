#! /bin/bash

echo $1

/usr/bin/time -v $1 2>&1 | grep "Maximum resident set size"