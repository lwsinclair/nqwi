/* jenner-check bundle autoexec
   Mirrors programs/config.sas: caps the observation count for a quick run.
   02_compare_rates.sas loops over the rate variables and draws, for each,
   a two-series SGPLOT comparing NQWI-computed rates to published rates.  */
options obs=100 nodate nonumber;
