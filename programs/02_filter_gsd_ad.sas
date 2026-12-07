/* Select the 2025 Adult Core Set GSD-AD records for ages 18 to 64. */
data work.gsd_ad_18_64;
    set work.cms_quality_raw;
    where reporting_program = 'Adult Core Set'
        and core_set_year = '2025'
        and measure_abbreviation = 'GSD-AD'
        and index(rate_definition, 'Ages 18 to 64') > 0;
run;

/* Count records by rate definition and CMS benchmark inclusion flag. */
proc freq data=work.gsd_ad_18_64;
    tables rate_definition * use_in_mean_median / list missing;
run;