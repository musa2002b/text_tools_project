import csv
import matplotlib.pyplot as plt

languages = []
third = []
past = []

with open("results/l1_normalized.csv", "r") as file:
    data = csv.DictReader(file)

    for row in data:
        languages.append(row["L1"])
        third.append(float(row["3S_per_1000"]))
        past.append(float(row["Past_per_1000"]))

x = list(range(len(languages)))

plt.bar([i - 0.2 for i in x], third, width=0.4, label="3S")
plt.bar([i + 0.2 for i in x], past, width=0.4, label="Past Tense")

plt.xticks(x, languages)
plt.xlabel("L1 Background")
plt.ylabel("Markers per 1,000 CHI Words")
plt.title("Normalized Verb Markers by L1 Background")
plt.legend()

plt.savefig("results/l1_normalized_graph.png")
plt.show()
