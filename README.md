# Chicago Ride-Sharing Market Analysis | Zuber

Academic data analytics project completed as part of the TripleTen program by Adélia Bristot. English translation and portfolio revisions were assisted by AI.

## Business objective
Assess the historical Chicago taxi market in November 2017 to support a prospective ride-sharing market entry: identify competitors, high-activity destinations and weather-related trip duration patterns.

## Tools and methodology
- PostgreSQL: joins, aggregation, CASE, date filtering and weather classification (documented in `queries.sql`).
- Python, pandas, Matplotlib and SciPy: validation, exploratory analysis, visualization and Welch's t-test.
- Optional HTML table extraction with pandas.
- Sensitivity analysis using timestamp-level averages to examine the independence assumption.

## Key findings
- Flash Cab recorded 19,558 trips on November 15–16, leading the observed company ranking.
- Loop, River North, Streeterville and West Loop led the average drop-off ranking.
- Of 1,068 route records, 1,062 had positive durations. Bad-weather trips averaged 20.6% longer (approximately 6.9 minutes); trip-level Welch p = 2.417e-11.
- When timestamps were weighted equally, the estimated difference fell to 183 seconds and was not statistically significant (p = 0.443). The trip-level inference is therefore sensitive to the unit of analysis.

## Recommendations and limitations
Investigate downtown pickup demand, competitor fleet availability and weather-aware ETA planning. The historical observations do not establish causality or current market demand. Shared weather timestamps may induce dependence; timestamp aggregation is a sensitivity check rather than a complete correction. Identical rows were retained because the export lacks trip IDs.

## Reproduce the analysis
1. Obtain the three original course CSV exports (`project_sql_result_01.csv`, `project_sql_result_04.csv`, `project_sql_result_07.csv`); filenames prefixed with `moved_` are also accepted. Place them in the project root or `data/`. They are not redistributed here.
2. Install dependencies: `python -m pip install -r requirements.txt` (Windows: `py -m pip install -r requirements.txt`).
3. Open `zuber_market_analysis.ipynb` in Jupyter and run all cells from the project root. The notebook has been executed with the supplied CSV exports. The source SQL database is not available for re-execution; optional live HTML retrieval is disabled by default and was not revalidated.
