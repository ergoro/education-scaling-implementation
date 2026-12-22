SCALING TARGETED INSTRUCTION IN PUBLIC SCHOOLS
Erick Gonzales Rocha, December 2026

RUN IN STATA
1. Extract the ZIP to a writable directory. Keep the folders together.
2. Save any open work. The master script clears memory at the start.
3. Change Stata's working directory to the extracted folder containing main.do.
   For example, on Windows run

       cd "C:/Research/Scaling"
       do main.do

The scripts target Stata 11 and use built-in commands only. 

DATA AND CITATION
Banerjee, Abhijit, Rukmini Banerji, James Berry, et al. 2017. Raw and
Replication Data for "From Proof of Concept to Scalable Policies" and
"Mainstreaming an Effective Intervention." Harvard Dataverse.
https://doi.org/10.7910/DVN/DUBA3J
Paper and published comparisons: https://doi.org/10.1257/jep.31.4.73


WHAT EACH SCRIPT DOES
main.do                Selects the input files and runs the modules in order.
code/01_monitoring.do  A1 and A2. Average by school and match visits 1 and 2.
code/02_pupils.do      A3. Restrict to the school year and prepare covariates.
code/03_estimate.do    A3. Estimate arm effects and the direct TMV-TM contrast.
code/04_checks.do      Verify counts, published percentages and new contrasts.
code/05_interviews.do  B1. Compare responses within interviews and run checks.
code/06_export.do      Write the six CSV files and draw figure B1 (.gph).

OUTPUT GUIDE
The output folder contains Stata datasets and CSV files of the same names.
a1_school_means      Table A1, equal weight per school with a valid measure.
a2_repeated_visits   Table A2. All pools TM and TMV. First visit use equals
                     first_only + repeat_use. Second visit use equals
                     second_only + repeat_use. strict_n requires complete
                     subject records at both visits among repeat users.
a3_samples           Sample sizes and unadjusted means by assignment.
a3_estimates         Table A3 uses model adjusted. M, TM and TMV compare
                     with control. TMV-TM compares the two offers directly.
                     Unadjusted and threshold models are sensitivity checks.
                     Threshold uses an outcome of ASER level 3 or higher.
                     Coefficients for this binary outcome are in proportions.
b1_pairs             Table B1. One denotes a fully correct explanation and
                     zero a partial or incorrect response. st means story,
                     punc punctuation, vocab vocabulary and para paragraph.
b2_materials         Use sample two for B1 margins, four for figure B1 and
                     nine for the restricted sample in its note. pct weights
                     interviews equally. school_pct weights schools equally.