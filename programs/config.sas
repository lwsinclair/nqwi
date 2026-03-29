%let vintage=R2015Q1;
%let outputs=../data/&vintage.;
%let inputs=/data/raw/nqwi/&vintage.;
%let akinputs=/data/raw/qwipu/qwi.&vintage./ak;

x mkdir &outputs.;
libname OUTPUTS "&outputs.";

filename MPRINT "test.sas";
