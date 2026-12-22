version 11.0
foreach table in a1_school_means a2_repeated_visits a3_samples a3_estimates b1_pairs b2_materials {
    use "output/`table'.dta", clear
    list, noobs clean
    outsheet using "output/`table'.csv", comma replace nolabel
}
* B1: percentage of fully correct purpose responses in the same 86 interviews.
use "output/b2_materials.dta", clear
keep if sample=="four"
gen byte pos = cond(item=="vocab",1,cond(item=="punc",2,cond(item=="st",3,4)))
label define task 1 "Vocabulary" 2 "Punctuation" 3 "Story" 4 "Paragraph"
label values pos task
graph bar (mean) pct, over(pos) ytitle("Fully correct (%)") ylabel(0(20)100) ///
    blabel(bar, format(%4.1f)) bar(1, color(teal)) graphregion(color(white)) ///
    name(materials, replace)
graph save "output/b1_materials.gph", replace
