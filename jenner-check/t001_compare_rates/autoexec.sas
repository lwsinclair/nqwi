/* jenner-check bundle autoexec
   Mirrors programs/config.sas: caps the observation count for a quick
   smoke run. The NQWI QA programs read national QWI levels and published
   rates, recompute the rates from the levels, and compare them.        */
options obs=100 nodate nonumber;
