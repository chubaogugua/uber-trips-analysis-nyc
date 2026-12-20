# Uber trips in New York City: analysis and visualisation

By Chuba Aniwetalu Ogugua. [Read my dissertation](DISSERTATION.md). Final-year project for a BSc (Hons) in Computing for Business, University of East London, submitted in May 2025.

I analysed 4,534,327 Uber pickups from April to September 2014, and daily trips and active vehicles for six bases from January to February 2015.

![Dashboard charts](dashboard.webp)

## Main findings

- Pickups grew 82% in six months, from 564,516 in April to 1,028,136 in September.
- 5pm is the busiest hour and Thursday the busiest day.
- 91% of pickups fall in two of five clusters, centred on Midtown and Lower Manhattan.
- XGBoost and Random Forest predicted daily trips best, with average errors of about 8% to 9%. On later days, Random Forest was best, at 6.9%.

## Files

| File | What it is |
|---|---|
| `DISSERTATION.md` | My final-year report, written out in full, with figures. The results match the notebook |
| `uber_analysis.ipynb` | Cleaning, charts, clustering, four prediction models and checks of the results (Python, Google Colab) |
| `pickup_map.R` | Map of pickups by base (R) |
| `uber_dashboard_corrected.pbix` | Dashboard (Power BI Desktop, Windows) |

## Running it

1. Open the notebook in Google Colab. Run the install cells, restart the session, then run the rest. It downloads the data from [FiveThirtyEight](https://github.com/fivethirtyeight/uber-tlc-foil-response) for you.
2. For the R script, download the six monthly files from the same page and change the folder in `setwd()` to where your data is.

## Notes

- This version of the notebook was corrected in December 2026. It checks for repeat rows, fixes three histograms, shows predicted values beside actual ones, sets a random seed for Random Forest, and adds two checks at the end: predicting later days, and the main findings with repeated rows removed.
- The dashboard no longer has the "Trips Hours" card, which wasn't a real measure. Two cards and the scatter chart axes have clearer labels.
- The R map now draws points in random order, so no base hides the others.
- The pickup heatmap code is adapted from a Medium article, linked in the notebook.
