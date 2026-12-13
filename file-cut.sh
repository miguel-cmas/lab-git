#!/bin/bash
f="$1"
n=$(( $(wc -l < "$f") / 10 ))
head -n "$n" "$f" > "cut_$f" && mv "cut_$f" "$f"
