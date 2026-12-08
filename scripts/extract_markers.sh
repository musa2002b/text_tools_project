#!/bin/bash

mkdir -p results

echo "Round,3S,Past,Ger" > results/marker_counts.csv

for round in output/round*
do
    name=$(basename "$round")

    grep '^%mor:' "$round/chi_data.txt" | grep -o 'Fin-Ind-Pres-S3' | wc -l > results/3s.txt

    grep '^%mor:' "$round/chi_data.txt" | grep -o 'Fin-Ind-Past' | wc -l > results/past.txt

    grep '^%mor:' "$round/chi_data.txt" | grep -o 'Ger-Pres-S' | wc -l > results/ger.txt

    third=$(cat results/3s.txt)
    past=$(cat results/past.txt)
    ger=$(cat results/ger.txt)

    echo "$name,$third,$past,$ger" >> results/marker_counts.csv
done

echo "Done!"
