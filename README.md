
# Verb Morphology in Child L2 English Learners

## Project Description

This project examines selected verbal morphology markers in child second-language (L2) English learners using the Paradis Corpus. The analysis focuses on three markers: third-person singular present (3S), past tense, and Ger-Pres-S.

The project compares marker frequencies across five longitudinal rounds and different first-language (L1) backgrounds.

## Research Question

How do the frequency and distribution of selected verbal morphology markers change across five longitudinal rounds in child L2 English learners, and how do these patterns vary according to children's L1 backgrounds?

## Data

The data comes from the Paradis Corpus in CHILDES. It contains five rounds of recordings from children learning English as a second language.

## Methods

Bash scripts were used to extract and clean child (CHI) utterances and their corresponding `%mor` tiers. GREP and AWK were used to count the selected morphology markers.

Marker frequencies were normalized per 1,000 CHI words to make comparisons across rounds and L1 groups more meaningful.

Python and Matplotlib were used to create visualizations.

## Selected Markers

- 3S: Fin-Ind-Pres-S3
- Past tense: Fin-Ind-Past
- Ger-Pres-S: Ger-Pres-S

## Project Structure

- `data/` – Original corpus data.
- `data_examples/` – Examples of raw and cleaned data.
- `output/` – Extracted and cleaned CHI data.
- `results/` – CSV files and graphs.
- `scripts/` – Bash and Python analysis scripts.

## Scripts

- `clean.sh` – Extracts and cleans CHI utterances.
- `extract_markers.sh` – Counts morphology markers across rounds.
- `l1_counts.sh` – Counts markers by child, round, and L1 background.
- `graph.py` – Creates a marker comparison graph.
- `normalized_graph.py` – Creates a normalized comparison graph.
- `l1_graph.py` – Creates an L1 comparison graph.
- `ger_graph.py` – Creates a graph for Ger-Pres-S markers.

## Results

The analysis showed that past tense marker frequency generally increased across the five rounds. Third-person singular frequency fluctuated, while Ger-Pres-S markers were very rare.

The L1 comparison also showed descriptive differences between language groups. These findings should be interpreted cautiously because the groups have different sample sizes and some children contributed data across multiple rounds.

## Tools Used

- Bash / Git Bash
- AWK
- GREP
- Python
- Matplotlib
