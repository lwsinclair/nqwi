/* jenner-check bundle autoexec
   Mirrors programs/config.sas: caps the observation count for a quick run.
   01_readin.sas / 03_test_state.sas read gzipped Census QWI extracts into
   SAS datasets via a long informat/input column map.                     */
options obs=100 nodate nonumber;
