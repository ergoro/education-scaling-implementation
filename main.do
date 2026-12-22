* Bihar, Teaching at the Right Level
* Change Stata's working directory to the folder containing main.do.
* Run: do main.do     (save any work in memory first).
version 11.0
clear all
set more off
if c(stata_version) < 12 {
    set memory 50m
}
set varabbrev off

capture mkdir "output"
capture log close biharlog
log using "output/bihar.log", text replace name(biharlog)

* Prefer the format-114 copies. New Stata versions can also use the originals.
local pm "data/bihar_pm_analysis_stata11.dta"
local pupils "data/bihar_analysis_stata11.dta"
capture confirm file "`pm'"
if _rc {
    local pm "data/bihar_pm_analysis.dta"
}
capture confirm file "`pupils'"
if _rc {
    local pupils "data/bihar_analysis.dta"
}
foreach input in "`pm'" "`pupils'" {
    capture confirm file "`input'"
    if _rc {
        display as error "Missing `input'. See README.txt for input names."
        log close biharlog
        exit 601
    }
}

* Load only the columns used. School and village IDs are distinct.
use schoolid treatment visitnumber pratham_training pratham_materials ///
    child_arrangement_ability hindi_child_arrangement math_child_arrangement ///
    material_hindi_any material_math_any using "`pm'", clear
do "code/01_monitoring.do"

use villageid hhid childid sample_school_year M TM TMV control ///
    base_aser_read_score base_aser_math_score age_year female base_standard ///
    end_aser_read_score end_aser_math_score using "`pupils'", clear
do "code/02_pupils.do"
do "code/03_estimate.do"
do "code/04_checks.do"
use schoolid visitnumber treatment tch_std4_lang_use* tch_std4_lang_actst ///
    tch_std4_lang_pur* using "`pm'", clear
do "code/05_interviews.do"
do "code/06_export.do"

display as result "Completed. See output/ for the tables, figure and log."
log close biharlog
