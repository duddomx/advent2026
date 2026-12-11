#!/bin/bash

sort ids.txt | uniq -c | sort -nr | head -n 3 | awk '{s+=$2} END {print s}'
