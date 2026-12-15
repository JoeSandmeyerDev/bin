#!/usr/bin/env bash

if [ "$#" -ne 3 ]; then
  echo "Usage: $0 <search_text> <replace_text> <file>"
  exit 1
fi

SEARCH="$1"
REPLACE="$2"
FILE="$3"

# Use '|' as the delimiter so forward slashes in paths/URLs don't break sed
if [[ "$OSTYPE" == "darwin"* ]]; then
  sed -i '' "s|${SEARCH}|${REPLACE}|g" "$FILE"
else
  sed -i "s|${SEARCH}|${REPLACE}|g" "$FILE"
fi
