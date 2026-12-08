import csv
import matplotlib.pyplot as plt

rounds = []
third = []
past = []
ger = []

with open("results/marker_counts.csv", "r") as file:
    data = csv.DictReader(file)

    for row in data:
        rounds.append(row["Round"])
        third.append(int(row["3S"]))
        past.append(int(row["Past"]))
        ger.append(int(row["Ger"]))

plt.plot(rounds, third, marker="o", label="Third Person Singular")
plt.plot(rounds, past, marker="o", label="Past Tense")
plt.plot(rounds, ger, marker="o", label="Ger-Pres-S")

plt.title("Verb Morphology Markers Across Five Rounds")
plt.xlabel("Rounds")
plt.ylabel("Number of Markers")
plt.legend()
plt.savefig("results/verb_markers.png")

plt.show()
