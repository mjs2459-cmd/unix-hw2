#!/bin/bash
echo "Total number of earthquakes:"
awk -F'\t' -v country="$1" 'NR>1 && $3==country' Year_Mag_Country.tsv | wc -l

echo "Largest earthquake magnitude:"
awk -F'\t' -v country="$1" 'NR>1 && $3==country {print $2}' Year_Mag_Country.tsv | sort -nr | head -n 1
