#!/bin/bash

FILE="data/items.txt"

total_items=$(wc -l < "$FILE")

top_item=$(awk '{if($2>max){max=$2;item=$1}} END{print item}' "$FILE")
top_qty=$(awk '{if($2>max){max=$2}} END{print max}' "$FILE")

echo "TOTAL_ITEMS=$total_items"
echo "TOP_ITEM=$top_item"
echo "TOP_QUANTITY=$top_qty"
