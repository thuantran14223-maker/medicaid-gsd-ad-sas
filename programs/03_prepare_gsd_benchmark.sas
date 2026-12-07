/* Keep the records CMS used to calculate state means and medians. */
data work.gsd_benchmark;
    set work.gsd_ad_18_64;
    where use_in_mean_median = 'Yes';

    /* Convert the published rate to a numeric percentage. */
    state_rate = input(strip(state_rate_raw), ?? best32.);
run;

/* Check that each rate definition has one numeric rate per state. */
proc sql;
    select rate_definition,
           count(*) as n_rows,
           count(distinct state) as n_states,
           count(state_rate) as n_numeric_rates
    from work.gsd_benchmark
    group by rate_definition;
quit;