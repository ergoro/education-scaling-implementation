* Appendix B. Each interview belongs to one school visit, not a unique teacher.
version 11.0
isid schoolid visitnumber
keep if inlist(treatment,"TM","TMV")
assert _N == 268
local items "st punc vocab para let hist idiom kahani wkahani"
* Q58 use (1=yes), Q60 purpose (1/2/3 = correct/partial/incorrect).
* Ineligible, missing and special codes never enter a denominator.
gen byte valid = 0
foreach j of local items {
    gen byte ok_`j' = (tch_std4_lang_pur`j' == 1) if ///
       tch_std4_lang_use`j' == 1 & inlist(tch_std4_lang_pur`j',1,2,3)
    replace valid = valid + !missing(ok_`j')
}
keep if !missing(ok_st,ok_punc)
assert _N == 100
assert inlist(tch_std4_lang_actst,1,2,3)
egen byte first = tag(schoolid)
quietly count if first
assert r(N)==96
quietly count if tch_std4_lang_actst==1
assert r(N)==55
quietly count if tch_std4_lang_actst==1 & ok_st==1
assert r(N)==36

preserve
    contract ok_st ok_punc, freq(interviews)
    sort ok_st ok_punc
    assert _N==4
    assert interviews==22 in 1
    assert interviews==34 in 2
    assert interviews==8 in 3
    assert interviews==36 in 4
    save "output/b1_pairs.dta", replace
restore

* Compare materials within a fixed set of interviews. Weight each record once,
* then average within schools to assess sensitivity to repeated interviews.
gen byte allfour = !missing(ok_st,ok_punc,ok_vocab,ok_para)
tempname fh
postfile `fh' str9 sample str10 item int interviews schools correct ///
    double pct school_pct using "output/b2_materials.dta", replace
foreach g in two four nine {
    preserve
        local set "st punc"
        if "`g'"=="four" {
            keep if allfour
            local set "st punc vocab para"
        }
        if "`g'"=="nine" {
            keep if valid==9
            local set "`items'"
        }
        egen byte tag = tag(schoolid)
        foreach j of local set {
            assert !missing(ok_`j')
            quietly summarize ok_`j', meanonly
            local n = r(N)
            local hits = r(sum)
            bysort schoolid: egen double schoolmean = mean(ok_`j')
            quietly summarize schoolmean if tag, meanonly
            local k = r(N)
            local avg = r(mean)
            post `fh' ("`g'") ("`j'") (`n') (`k') (`hits') ///
                (100*`hits'/`n') (100*`avg')
            drop schoolmean
        }
    restore
}
postclose `fh'
use "output/b2_materials.dta", clear
isid sample item
assert _N==15
assert interviews==100 & schools==96 if sample=="two"
assert interviews==86 & schools==84 if sample=="four"
assert interviews==66 & schools==64 if sample=="nine"
assert correct==44 if sample=="two" & item=="st"
assert correct==70 if sample=="two" & item=="punc"
assert correct==38 if sample=="four" & item=="st"
assert correct==60 if sample=="four" & item=="punc"
assert correct==65 if sample=="four" & item=="vocab"
assert correct==37 if sample=="four" & item=="para"
assert correct==30 if sample=="nine" & item=="st"
assert correct==45 if sample=="nine" & item=="punc"
