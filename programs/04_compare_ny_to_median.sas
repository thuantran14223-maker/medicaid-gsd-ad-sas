/* Calculate the unweighted median of state rates for each threshold. */
proc means data=work.gsd_benchmark nway noprint;
    class rate_definition;
    var state_rate;
    output out=work.gsd_medians(drop=_type_ _freq_)
        n=n_states
        median=state_median;
run;

/* Compare New York with the calculated and CMS-published medians. */
proc sql;
    create table work.gsd_ny_comparison as
    select ny.rate_definition,
           m.n_states,
           ny.state_rate as ny_rate format=6.1,
           m.state_median format=6.2,
           input(ny.median_raw, best32.) as cms_median format=6.1,
           ny.state_rate - m.state_median as difference_pp format=7.2
    from work.gsd_benchmark as ny
    inner join work.gsd_medians as m
        on ny.rate_definition = m.rate_definition
    where ny.state = 'New York'
    order by ny.rate_definition;
quit;

/* Display the two New York comparisons. */
proc print data=work.gsd_ny_comparison noobs;
run;