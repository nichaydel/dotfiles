#/bin/bash

# 1. Read the code selection from Helix
# 2. Use sed to remove lines starting with optional whitespace and a semicolon
# 3. Use sed to strip inline comments (stripping from ';' to the end of the line)
# 4. Collapse consecutive newlines/spaces into single spaces using tr
cleaned_code=$(cat | sed -E 's/^[[:space:]]*;.*$//g' | sed -E 's/;.*$//g' | tr '\n' ' ' | tr -s ' ')

# Ensure we are not sending an empty string to tmux
if [ -n "$cleaned_code" ]; then
  tmux send-keys -t .+ -l " $cleaned_code "
fi
tmux send-keys -t .+ Enter
