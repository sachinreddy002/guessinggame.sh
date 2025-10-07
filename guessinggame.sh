#!/usr/bin/env bash
# File: guessinggame.sh

# Function to count files
function file_count {
    echo $(ls -1 | wc -l)
}

# Store the actual number of files
num_files=$(file_count)

echo "Welcome to the Guessing Game!"
echo "Try to guess how many files are in the current directory."

# Start guessing loop
while true; do
    read -p "Enter your guess: " guess

    # Check if input is a number
    if ! [[ $guess =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid number."
        continue
    fi

    if [[ $guess -lt $num_files ]]; then
        echo "Too low! Try again."
    elif [[ $guess -gt $num_files ]]; then
        echo "Too high! Try again."
    else
        echo "🎉 Congratulations! You guessed right."
        echo "There are $num_files files in this directory."
        break
    fi
done
