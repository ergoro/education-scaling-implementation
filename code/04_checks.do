* Fail if a different input or specification changes the report's results.
version 11.0
use "output/a1_school_means.dta", clear
isid treatment
assert _N == 4
assert n_train == 63 & n_use == 59 & n_group == 60 if treatment == "C"
assert n_train == 64 & n_use == 63 & n_group == 63 if treatment == "M"
assert n_train == 66 & n_use == 64 & n_group == 65 if treatment == "TM"
assert n_train == 68 & n_use == 65 & n_group == 65 if treatment == "TMV"
assert round(training*10)==14  & round(materials*10)==8   & round(grouping*10)==0  if treatment=="C"
assert round(training*10)==56  & round(materials*10)==336 & round(grouping*10)==16 if treatment=="M"
assert round(training*10)==844 & round(materials*10)==625 & round(grouping*10)==38 if treatment=="TM"
assert round(training*10)==847 & round(materials*10)==692 & round(grouping*10)==0  if treatment=="TMV"

use "output/a2_repeated_visits.dta", clear
isid treatment
assert _N == 3
assert paired == neither + first_only + second_only + repeat_use
assert schools == 134 & two_visits == 129 & paired == 103 if treatment == "All"
assert any_use == 90 & changed == 42 & repeat_use == 48 if treatment == "All"
assert ever_grouped == 1 & strict_n == 33 & strict_grouped == 1 if treatment == "All"
assert paired == 52 & repeat_use == 22 & ever_grouped == 1 if treatment == "TM"
assert paired == 51 & repeat_use == 26 & ever_grouped == 0 if treatment == "TMV"

use "output/a3_estimates.dta", clear
isid subject model comparison
assert _N == 24
assert n == 6490 & villages == 156
assert lower < estimate & estimate < upper & !missing(upper)
assert inrange(pvalue,0,1)
keep if comparison == "TMV-TM"
assert _N == 6
assert abs(estimate-.130754)<.00001 & abs(se-.063266)<.00001 if model=="adjusted" & subject=="read"
assert abs(estimate-.115900)<.00001 & abs(se-.050581)<.00001 if model=="adjusted" & subject=="math"
assert abs(estimate-.194282)<.00001 if model=="unadjusted" & subject=="read"
assert abs(estimate-.163695)<.00001 if model=="unadjusted" & subject=="math"
assert abs(estimate-.028687)<.00001 if model=="threshold" & subject=="read"
assert abs(estimate-.040839)<.00001 if model=="threshold" & subject=="math"
display as result "Monitoring counts and outcome contrasts passed the reference checks."
