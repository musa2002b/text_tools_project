import csv
import matplotlib.pyplot as plt

rounds = []
ger = []

with open("results/marker_counts.csv", "r") as file:
    data = csv.DictReader(file)

    for row in data:
        rounds.append(row["Round"])
        ger.append(int(row["Ger"]))

plt.bar(rounds, ger)

plt.title("Ger-Pres-S Markers Across Five Rounds")
plt.xlabel("Rounds")
plt.ylabel("Number of Markers")

plt.savefig("results/ger_markers.png")
plt.show()
