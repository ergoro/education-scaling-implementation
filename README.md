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

## Repository structure

The repository follows an **Input → Code → Output** structure to facilitate transparency and reproducibility.

The [master do-file (main.do)](main.do) coordinates the different stages of the empirical analysis.

### 1. Input — Data

The analysis uses two datasets from the Teaching at the Right Level experiments in Bihar, India.

- School-level process-monitoring data.
- Pupil-level learning assessment data.

The original datasets and accompanying documentation are available through [Harvard Dataverse](https://doi.org/10.7910/DVN/DUBA3J).

The datasets have been converted to a format compatible with Stata 11.

### 2. Code — Data preparation and empirical analysis

All analytical scripts are written in Stata.

- [Master do-file](main.do): coordinates the research workflow.
- [Supporting do-files](code/): data preparation, statistical analysis, output generation and validation.

The empirical analysis comprises the following components:

1. Replication of published findings.
2. Analysis of implementation consistency across school visits.
3. Estimation of incremental learning gains from volunteer support.
4. Analysis of teachers' understanding of the pedagogical purpose of instructional materials.
5. Sensitivity analysis and validation.

### 3. Output — Tables and figures

The empirical analysis generates the following research outputs:

| Output | Description |
| --- | --- |
| Table A1 | School-year implementation by assignment |
| Table A2 | Consistency of implementation across successive monitoring visits |
| Table A3 | Estimated differences in skill levels at the end of the school year |
| Table B1 | Teachers' understanding of the pedagogical purpose of instructional materials |
| Figure B1 | Share of fully correct explanations across four teaching materials |

## Reproducing the analysis

The scripts are designed for compatibility with Stata 11.

To reproduce the empirical analysis:

1. Clone or download this repository.
2. Obtain the required datasets and preserve the directory structure.
3. Set the project directory in [main.do](main.do).
4. Execute the master do-file in Stata.
5. Consult the generated tables, figures and logs.

## Empirical contributions

- **Replication:** Reproduction of selected published findings on classroom implementation and student learning outcomes.
- **Implementation consistency:** Examination of repeated materials use and observed grouping by learning level.
- **Learning outcomes:** Estimation of incremental learning gains from adding volunteer support to teacher training and instructional materials.
- **Pedagogical understanding:** Exploratory analysis of teachers' ability to explain the purpose of different instructional materials.

## Research limitations

The additional empirical analyses are exploratory.

Descriptive findings from process-monitoring data do not establish causal relationships between implementation practices and learning outcomes.

The analysis seeks to generate hypotheses and identify promising directions for further implementation research.

## References

Banerjee, Abhijit, Rukmini Banerji, James Berry, Esther Duflo, Harini Kannan, Shobhini Mukerji, Marc Shotland, and Michael Walton. 2017a. "From Proof of Concept to Scalable Policies: Challenges and Solutions, with an Application." *Journal of Economic Perspectives* 31 (4): 73–102.

[Original publication](https://doi.org/10.1257/jep.31.4.73)

Banerjee, Abhijit, Rukmini Banerji, James Berry, Esther Duflo, Harini Kannan, Shobhini Mukerji, Marc Shotland, and Michael Walton. 2017b. "Raw and Replication Data for: 'From Proof of Concept to Scalable Policies' and 'Mainstreaming an Effective Intervention.'" Harvard Dataverse.

[Original data and replication materials](https://doi.org/10.7910/DVN/DUBA3J)

## Author

**Erick Gonzales Rocha, Ph.D.**

Research interests: development economics, implementation science, institutional capacity and evidence-based public policy.
