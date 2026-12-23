#!/bin/bash
LOCAL_VAR="Global value"
my_function() {
    local LOCAL_VAR="I am local"
    GLOBAL_VAR="I am global"

    echo "Inside function:"
    echo "$LOCAL_VAR"
    echo "$GLOBAL_VAR"
}

my_function

echo
echo "Outside function	LOCAL_VAR: $LOCAL_VAR "
echo "$GLOBAL_VAR"
echo "$LOCAL_VAR"
