# education-scaling-implementation

Replication and empirical extensions of Teaching at the Right Level (Banerjee et al. 2017a), with a focus on implementation science and scaling educational interventions.

## Research project

**On Processes and Systems for Scaling Educational Interventions**

Erick Gonzales Rocha | December 2026

## Overview

This project examines how experimental evidence and implementation science can inform the scaling of educational interventions within government education systems.

Drawing on the Teaching at the Right Level (TaRL) experiments in Bihar, India, the project replicates selected published findings and develops additional empirical analyses to explore how process-monitoring data can inform implementation decisions.

The broader research agenda focuses on three complementary priorities:

- Understanding the institutional determinants of successful scaling.
- Making implementation monitoring diagnostic and adaptive.
- Moving from remedial education towards the prevention of learning deficits.

## Empirical contributions

The empirical analysis comprises four main components:

- **Replication:** Reproduction of published findings on classroom implementation and student learning outcomes.
- **Implementation consistency:** Analysis of changes in observed materials use across successive school monitoring visits and their relationship with pedagogical fidelity.
- **Learning outcomes:** Estimation of incremental learning gains from adding volunteer support to teacher training and instructional materials.
- **Pedagogical understanding:** Exploratory analysis of teachers' ability to explain the purpose of different instructional materials, with implications for diagnostic monitoring, targeted coaching and teacher education.

## Repository structure

    education-scaling-implementation/
    ├── data/       # Original and processed datasets
    ├── code/       # Stata do-files
    ├── output/     # Tables, figures and logs
    ├── docs/       # Research documentation
    └── README.md

## Data

The original datasets are publicly available through Harvard Dataverse:

Banerjee et al. (2017b). Raw and Replication Data for "From Proof of Concept to Scalable Policies" and "Mainstreaming an Effective Intervention."

https://doi.org/10.7910/DVN/DUBA3J

The analysis uses two datasets from the Bihar experiments:

- School-level process-monitoring data.
- Pupil-level learning assessment data.

The original data are credited to their respective authors.

## Software and reproducibility

The do-files are designed for compatibility with Stata 11.

The master do-file coordinates data preparation, statistical analysis, output generation and validation.

To reproduce the analysis:

1. Clone or download this repository.
2. Obtain the required datasets.
3. Set the project directory in the master do-file.
4. Execute the master do-file in Stata.
5. Consult the generated tables, figures and logs.

## Research limitations

The additional empirical analyses are exploratory.

Descriptive findings from process-monitoring data do not establish causal relationships between implementation practices and learning outcomes. The analysis seeks to generate hypotheses and identify promising directions for further implementation research.

## References

Banerjee, Abhijit, Rukmini Banerji, James Berry, Esther Duflo, Harini Kannan, Shobhini Mukerji, Marc Shotland, and Michael Walton. 2017a. "From Proof of Concept to Scalable Policies: Challenges and Solutions, with an Application." *Journal of Economic Perspectives* 31 (4): 73–102.

https://doi.org/10.1257/jep.31.4.73

Banerjee, Abhijit, Rukmini Banerji, James Berry, Esther Duflo, Harini Kannan, Shobhini Mukerji, Marc Shotland, and Michael Walton. 2017b. "Raw and Replication Data for: 'From Proof of Concept to Scalable Policies' and 'Mainstreaming an Effective Intervention.'" Harvard Dataverse.

https://doi.org/10.7910/DVN/DUBA3J

## Author

**Erick Gonzales Rocha, Ph.D.**

Research interests: development economics, implementation science, institutional capacity and evidence-based public policy.
