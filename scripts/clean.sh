
#!/bin/bash

mkdir -p output

for round in data/data/round*
do
    name=$(basename "$round")
    mkdir -p "output/$name"

    > "output/$name/chi_data.txt"

    for file in "$round"/*.cha
    do
        awk '
        /^\*CHI:/ {
            chi = $0
            gsub(/\([^)]*\)/, "", chi)
            gsub(/&[^ ]+/, "", chi)
            gsub(/\[[^]]*\]/, "", chi)
            gsub(/[<>]/, "", chi)
            next
        }

        /^%mor:/ {
            if (chi != "") {
                print chi
                print $0
            }
            chi = ""
        }

        /^\*/ {
            chi = ""
        }
        ' "$file" >> "output/$name/chi_data.txt"
    done
done

echo "Cleaning completed"
