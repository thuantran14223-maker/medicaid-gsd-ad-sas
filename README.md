
# Medicaid GSD-AD Analysis: New York vs. State Medians

## Project Objective

This project uses SAS Studio to compare New York’s reported Medicaid
Glycemic Status Assessment for Patients With Diabetes (GSD-AD) rates
for adults aged 18–64 with the median rates across 38 states,
including New York. The analysis examines two indicators: glycemic
status below 8.0% (higher is better) and glycemic status above 9.0%
(lower is better).

## HEDIS Measure Context

Glycemic Status Assessment for Patients With Diabetes (GSD) is an NCQA
HEDIS measure. CMS uses this measure in the Medicaid Adult Core Set as
GSD-AD and reports results by age group. This project uses published
state-level rates for adults aged 18–64 and calculates a benchmark
median across 38 states, including New York.

[CMS Adult Core Set technical specifications for GSD-AD](https://www.medicaid.gov/sites/default/files/2025-03/medicaid-adult-core-set-manual.pdf#page=108)

**Related project:** [HEDIS GSD Measure Calculation in SAS](https://github.com/thuantran14223-maker/hedis-gsd-sas-simulation) demonstrates how to build the eligible denominator, select each member's latest HbA1c result, and calculate numerator counts and rates using synthetic member-level data.

## Data Source

The analysis uses publicly reported state-level performance rates from the
Centers for Medicare & Medicaid Services (CMS) 2025 Child and Adult Health Care
Quality Measures dataset. The project uses the Adult Core Set measure for
Glycemic Status Assessment for Patients With Diabetes (GSD-AD) and focuses on
adults aged 18–64.

Source file: `2025-child-and-adult-health-care-quality-measures.csv`

[Download the CSV from Medicaid.gov](https://download.medicaid.gov/data/2025-child-and-adult-health-care-quality-measures.csv)

## Benchmark Method

For each glycemic status threshold (`<8.0%` and `>9.0%`), the benchmark
is the median of the reported rates for adults aged 18–64 across 38
states, including New York. Each state contributes one rate per
threshold and receives equal weight.

For each threshold, the 38 state rates are sorted from lowest to highest.
The median is the average of the 19th and 20th rates. The difference is
calculated as New York’s rate minus the state median and is expressed
in percentage points.

## Visualization

![Bar chart comparing New York and the 38-state medians at the below-8.0% and above-9.0% glycemic status thresholds](medicaid_gsd_ad_ny_vs_median.png)

The chart compares New York’s reported rates with the 38-state medians
for adults aged 18–64. Higher rates are better for the `<8.0%` indicator,
and lower rates are better for the `>9.0%` indicator.

## Key Findings

| Glycemic status threshold | Desired direction | New York | Median of 38 states | Difference (percentage points) |
| --- | --- | ---: | ---: | ---: |
| `<8.0%` | Higher is better | 63.60% | 47.60% | +16.00 |
| `>9.0%` | Lower is better | 27.20% | 43.85% | −16.65 |

New York's reported rates were more favorable than the corresponding
state medians for both thresholds. Its rate was 16.00 percentage points
above the median for the `<8.0%` indicator and 16.65 percentage points
below the median for the `>9.0%` indicator.

## Reproduce the Analysis in SAS Studio

1. Create a project folder in SAS Studio. Place
   `2025-child-and-adult-health-care-quality-measures.csv` in the project
   folder and keep the five SAS programs in its `programs/` subfolder.

2. Update the paths in `programs/01_import_and_check.sas` and
   `programs/05_plot_ny_vs_median.sas` to match your SAS Studio project
   folder. The first program needs the full input CSV path. The last
   program uses `ODS LISTING GPATH=` to set the chart output folder.

3. Run the programs in the order shown below in the same SAS Studio
   session. Later programs use temporary datasets created in the `WORK`
   library by earlier programs. If you start a new session, rerun from
   program `01`.

   | Program | Purpose |
   | --- | --- |
   | `programs/01_import_and_check.sas` | Import the source CSV and inspect the data. |
   | `programs/02_filter_gsd_ad.sas` | Filter the data to the GSD-AD measure. |
   | `programs/03_prepare_gsd_benchmark.sas` | Prepare the state rates for benchmarking. |
   | `programs/04_compare_ny_to_median.sas` | Calculate the state medians and compare them with New York's rates. |
   | `programs/05_plot_ny_vs_median.sas` | Create and export the comparison chart. |

4. Check that both comparisons use 38 state rates and that the results
   match the **Key Findings** table. Confirm that
   `medicaid_gsd_ad_ny_vs_median.png` appears in the project folder.