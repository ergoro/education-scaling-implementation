* School-year flag supplied by the authors. Keep outcome-specific samples.
version 11.0
assert _N == 15701
keep if sample_school_year == 1
assert _N == 6534
isid villageid hhid childid
assert M + TM + TMV + control == 1
foreach arm in M TM TMV control {
    assert inlist(`arm',0,1)
    bysort villageid: assert `arm' == `arm'[1]
}
assert inlist(female,0,1)
foreach subject in read math {
    rename end_aser_`subject'_score score_`subject'
    assert inlist(score_`subject',0,1,2,3,4) if !missing(score_`subject')
    * ASER level 3 or higher: paragraph reading, or subtraction in maths.
    generate byte skill_`subject' = (score_`subject' >= 3) if !missing(score_`subject')
}

* Missing baselines: keep the child, include a separate flag for each replacement.
* Zero is a placeholder, not an assumption about the missing baseline value.
foreach x in base_aser_read_score base_aser_math_score base_standard age_year {
    generate byte miss_`x' = missing(`x')
    replace `x' = 0 if miss_`x' == 1
}
preserve
    generate str3 arm = "C"
    foreach a in M TM TMV {
        replace arm = "`a'" if `a' == 1
    }
    egen byte tag_village = tag(villageid)
    generate byte child = 1
    collapse (sum) children=child villages=tag_village ///
        (count) n_read=score_read n_math=score_math ///
        (mean) mean_read=score_read mean_math=score_math, by(arm)
    sort arm
    save "output/a3_samples.dta", replace
restore
