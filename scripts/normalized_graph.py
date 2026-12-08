import csv
import matplotlib.pyplot as plt

rounds = []
third = []
past = []
ger = []

with open("results/normalized_counts.csv", "r") as file:
    data = csv.DictReader(file)

    for row in data:
        rounds.append(row["Round"])
        third.append(float(row["3S_per_1000"]))
        past.append(float(row["Past_per_1000"]))
        ger.append(float(row["Ger_per_1000"]))

plt.plot(rounds, third, marker="o", label="3S")
plt.plot(rounds, past, marker="o", label="Past Tense")
plt.plot(rounds, ger, marker="o", label="Ger-Pres-S")

plt.title("Verb Morphology Markers per 1,000 CHI Words")
plt.xlabel("Longitudinal Rounds")
plt.ylabel("Markers per 1,000 Words")
plt.legend()

plt.savefig("results/normalized_graph.png")
plt.show()
