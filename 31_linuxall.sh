#!/bin/bash

# Set the search directory 
search_dir="."

# Initialize the count 
count=0

# Find and process files safely
while IFS= read -r file; do
  occurrences=$(grep -o "Linux" "$file" | wc -l) 
  count=$((count + occurrences))
done < <(find "$search_dir" -type f -name "*.txt")

# Print the total count
echo "Total count of 'Linux' in all .txt files: $count"
