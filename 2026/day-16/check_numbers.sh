#!/bin/bash

read -p "Enter a number: " NUMBER

if [ "$NUMBER" -gt 0 ]; then
    echo "The number is positive"
elif [ "$NUMBER" -lt 0 ]; then
    echo "The number is negative"
else
    echo "The number is zero"
fi
