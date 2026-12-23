
#!/bin/bash

echo "$0"

echo "you gave a total of $# args"

for num in "$@"
do
	echo "$num"
done
echo "done"
