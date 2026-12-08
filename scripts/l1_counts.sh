#!/bin/bash

mkdir -p results

echo "Child,L1,Round,CHI_Words,3S,Past,Ger" > results/l1_counts.csv

for round in data/data/round*
do
    for file in "$round"/*.cha
    do
        child=$(basename "$file" .cha)
        child=${child%[1-5]}
        round_no=$(basename "$round" | sed 's/round//')

        l1=$(grep '^@L1 of CHI:' "$file" | head -1 | sed 's/.*://; s/[[:space:]]//g')

        if [ -z "$l1" ]
        then
            if [ "$child" = "dnnc" ] || [ "$child" = "dnns" ]
            then
                l1=zho
            else
                continue
            fi
        fi

        awk '
/^\*CHI:/ {
    chi=$0
    gsub(/\([^)]*\)/, "", chi)
    gsub(/&[^ ]+/, "", chi)
    gsub(/\[[^]]*\]/, "", chi)
    gsub(/[<>]/, "", chi)
    next
}

/^%mor:/ && chi!="" {
    sub(/^\*CHI:[[:space:]]*/, "", chi)

n=split(chi, words, /[[:space:]]+/)

for (i=1; i<=n; i++) {
    if (words[i] != "") count++
}

    print $0
    chi=""
    next
}

/^\*/ {
    chi=""
}

END {
    print "WORDS=" count > "/dev/stderr"
}
' "$file" > results/temp.txt 2> results/word_count.txt

        words=$(sed 's/WORDS=//' results/word_count.txt)

        third=$(grep -o 'Fin-Ind-Pres-S3' results/temp.txt | wc -l)
        past=$(grep -o 'Fin-Ind-Past' results/temp.txt | wc -l)
        ger=$(grep -o 'Ger-Pres-S' results/temp.txt | wc -l)

        echo "$child,$l1,$round_no,$words,$third,$past,$ger" >> results/l1_counts.csv
    done
done

rm results/temp.txt results/word_count.txt

echo "Done!"
