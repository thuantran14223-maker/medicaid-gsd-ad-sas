/* Import the CMS 2025 Core Set CSV and preserve the original rate and denominator values. */
data work.cms_quality_raw;
    infile "/home/u64647594/Medicaid_GSD_AD_Portfolio/2025-child-and-adult-health-care-quality-measures.csv"
        dsd dlm=',' firstobs=2 truncover lrecl=32767 encoding='utf-8';

    length
        state $80
        domain reporting_program $120
        measure_name $500
        measure_abbreviation $32
        measure_type $160
        rate_definition $1000
        core_set_year $8
        population $1000
        methodology $200
        denominator_raw state_rate_raw states_reporting_raw $40
        mean_raw median_raw bottom_quartile_raw top_quartile_raw $40
        notes $4000
        source $1000
        state_specific_comments $8000
        use_in_mean_median $16
    ;

    input
        state $
        domain $
        reporting_program $
        measure_name $
        measure_abbreviation $
        measure_type $
        rate_definition $
        core_set_year $
        population $
        methodology $
        denominator_raw $
        state_rate_raw $
        states_reporting_raw $
        mean_raw $
        median_raw $
        bottom_quartile_raw $
        top_quartile_raw $
        notes $
        source $
        state_specific_comments $
        use_in_mean_median $
    ;
run;

proc contents data=work.cms_quality_raw varnum;
run;