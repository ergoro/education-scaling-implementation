* Replicate the four-arm model, then test the difference directly.
* One row per coefficient or contrast. Confidence limits use G-1 df.
version 11.0
local adjust "base_aser_read_score base_aser_math_score female age_year base_standard"
local adjust "`adjust' miss_base_aser_read_score miss_base_aser_math_score miss_age_year miss_base_standard"
tempname results
postfile `results' str8 subject str12 model str10 comparison long n int villages ///
    double estimate se lower upper pvalue using "output/a3_estimates.dta", replace

foreach subject in read math {
    foreach model in adjusted unadjusted threshold {
        local outcome score_`subject'
        local controls "`adjust'"
        if "`model'" == "unadjusted" {
            local controls ""
        }
        if "`model'" == "threshold" {
            local outcome skill_`subject'
        }
        regress `outcome' M TM TMV `controls', vce(cluster villageid)
        local n = e(N)
        local g = e(N_clust)
        local df = e(df_r)
        assert `df' == `g' - 1
        foreach contrast in M TM TMV TMV-TM {
            quietly lincom `contrast'
            scalar bihar_b = r(estimate)
            scalar bihar_se = r(se)
            scalar bihar_hw = invttail(`df',0.025) * bihar_se
            scalar bihar_p = 2 * ttail(`df',abs(bihar_b/bihar_se))
            post `results' ("`subject'") ("`model'") ("`contrast'") (`n') (`g') ///
                (bihar_b) (bihar_se) (bihar_b-bihar_hw) (bihar_b+bihar_hw) (bihar_p)
        }
    }
}
postclose `results'
scalar drop bihar_b bihar_se bihar_hw bihar_p
