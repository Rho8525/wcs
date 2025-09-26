#!/bin/bash

#cowsay "hello" | for ((i=1; i<=$1; i++))
#do
#	cowsay -n
#done | cowsay -n

output=$(cowsay "hello")

# Loop to chain the commands
for ((i=1; i<=$1; i++)); do
    # Pipe the current output into the next cowsay command
    output=$(echo "$output" | cowsay -n)
done

# Print the final result
echo "$output"
