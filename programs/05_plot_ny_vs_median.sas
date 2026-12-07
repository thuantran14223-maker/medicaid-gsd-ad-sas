/* Check variable names, data types, and formats before plotting. */
proc contents data=work.gsd_ny_comparison varnum;
run;

/* Review the two comparison rows that will appear in the chart. */
proc print data=work.gsd_ny_comparison noobs;
run;

/* Create short threshold labels and one row per comparison group. */
data work.gsd_ny_plot;
    length threshold_label $40 comparison_group $25;
    set work.gsd_ny_comparison;

    if index(rate_definition, '<8.0%') > 0 then
        threshold_label = '<8.0% (Higher is better)';
    else if index(rate_definition, '>9.0%') > 0 then
        threshold_label = '>9.0% (Lower is better)';
    else delete;

    comparison_group = 'New York';
    rate = ny_rate;
    output;

    comparison_group = 'Median of 38 states';
    rate = state_median;
    output;

    keep threshold_label comparison_group rate;
    format rate 6.2;
run;

/* Verify the four rows before creating the chart. */
proc print data=work.gsd_ny_plot noobs;
run;

/* Compare New York with the state median at each threshold. */
/* Export the chart as a PNG in the project folder. */
ods listing gpath="/home/u64647594/Medicaid_GSD_AD_Portfolio";
ods graphics / reset=index
    imagename="medicaid_gsd_ad_ny_vs_median"
    imagefmt=png
    width=1000px height=700px;

title "Medicaid GSD-AD Rates, Ages 18-64";
title2 "New York Compared with the Median of 38 States";
footnote "The 38 states used to calculate each median include New York.";

proc sgplot data=work.gsd_ny_plot;
    vbar threshold_label /
        response=rate
        group=comparison_group
        groupdisplay=cluster
        grouporder=data
        datalabel;

    xaxis discreteorder=data label="Glycemic status threshold";
    yaxis label="Rate (%)" values=(0 to 100 by 20) grid;
    keylegend / title="";
run;

/* Clear titles and footnotes for subsequent output. */
title;
footnote;
/* Close the export destination and reset graphics options. */
ods listing close;
ods graphics / reset=all;