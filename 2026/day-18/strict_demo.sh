#!/bin/bash

set -euo pipefail

echo "Testing without pipefail"

ls /this_is_a_test | echo "phase 2"

echo "This line may execute"
