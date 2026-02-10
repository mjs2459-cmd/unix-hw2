#!/bin/bash
awk -F'\t' -v country="$1" 'NR>1 && $3==country' Year_Mag_Country.tsv | wc -l
chmod +x countEq.sh

