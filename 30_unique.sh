#!/bin/bash

# Prompt the user for the file name 
echo "Enter the file name: "
read file

# Check if the file exists 
if [ ! -f "$file" ]; then 
  echo "File not found." 
  exit 1
fi

# Convert contents to lowercase and replace non-alphanumeric characters with spaces
contents=$(tr '[:upper:]' '[:lower:]' < "$file" | sed 's/[^a-z0-9]/ /g') 

# Create an array of words
words=($contents)

# Count occurrences
declare -A count
for word in "${words[@]}"; do 
  if [ -n "$word" ]; then
    ((count[$word]++)) 
  fi
done

# Print results
echo "Unique words in $file:"
for word in "${!count[@]}"; do 
  echo "$word: ${count[$word]}" 
done
