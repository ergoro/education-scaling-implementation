* Input: visit records loaded by main.do. No child-level linkage.
version 11.0
assert _N == 509
isid schoolid visitnumber
assert inlist(treatment,"C","M","TM","TMV")
bysort schoolid (visitnumber): assert treatment == treatment[1]
assert inrange(pratham_training,0,1) if !missing(pratham_training)
foreach x in pratham_materials child_arrangement_ability {
    assert inlist(`x',0,1) if !missing(`x')
}

* A1: average visits within school first, then give each school equal weight.
preserve
    rename pratham_training training
    rename pratham_materials materials
    rename child_arrangement_ability grouping
    recast double training materials grouping
    collapse (mean) training materials grouping, by(treatment schoolid)
    assert _N == 263
    generate byte one = 1
    collapse (mean) training materials grouping (sum) schools=one ///
        (count) n_train=training n_use=materials n_group=grouping, by(treatment)
    foreach x in training materials grouping {
        replace `x' = 100 * `x'
    }
    order treatment schools training n_train materials n_use grouping n_group
    sort treatment
    save "output/a1_school_means.dta", replace
restore

* A2: match visits 1 and 2 within a school. Never turn a missing visit into zero.
keep if inlist(treatment,"TM","TMV") & inlist(visitnumber,1,2)
generate byte complete = !missing(hindi_child_arrangement,math_child_arrangement, ///
    material_hindi_any,material_math_any)
generate byte one = 1
generate byte use1 = pratham_materials if visitnumber == 1
generate byte use2 = pratham_materials if visitnumber == 2
collapse (sum) visits=one complete_visits=complete ///
    (max) use1 use2 grouped=child_arrangement_ability ///
    (count) group_obs=child_arrangement_ability, by(treatment schoolid)
assert _N == 134
generate byte pair = !missing(use1,use2)
generate byte repeat_use = (use1 == 1 & use2 == 1) if pair
generate byte first_only = (use1 == 1 & use2 == 0) if pair
generate byte second_only = (use1 == 0 & use2 == 1) if pair
generate byte neither = (use1 == 0 & use2 == 0) if pair
assert repeat_use + first_only + second_only + neither == 1 if pair
assert group_obs == 2 if repeat_use == 1
generate byte grouped_repeat = grouped if repeat_use == 1
generate byte strict_repeat = grouped if repeat_use == 1 & complete_visits == 2
generate byte two_visits = visits == 2
generate byte school = 1

* Summarise separately and together. The pooled estimates describe schools.
expand 2, generate(pooled)
replace treatment = "All" if pooled == 1
collapse (sum) schools=school two_visits paired=pair neither first_only ///
    second_only repeat_use ever_grouped=grouped_repeat strict_grouped=strict_repeat ///
    (count) strict_n=strict_repeat, by(treatment)
generate int any_use = first_only + second_only + repeat_use
generate int changed = first_only + second_only
generate double pct_any = 100 * any_use / paired
generate double pct_repeat = 100 * repeat_use / paired
generate double pct_change = 100 * changed / paired
generate double pct_group_repeat = 100 * ever_grouped / repeat_use
generate double pct_group_strict = 100 * strict_grouped / strict_n
sort treatment
save "output/a2_repeated_visits.dta", replace
