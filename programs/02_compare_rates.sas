/* check rates */

%include "config.sas";

%let levelvars=HirA Sep FrmJbGn FrmJbLs HirR FrmJbGnS FrmJbLsS SepS HirAS;

%macro create_rates(postname=sa_f_gn_ns_op_u,classvars=industry agegrp sex,where=sex='0' and agegrp='A00' and industry='00');

data postrates;
	set OUTPUTS.qwi_us_&postname.(keep=year quarter &classvars. &levelvars. Emp EmpEnd EmpS EmpSpv);
	post_eb2=(Emp + EmpEnd)/2;
	if EmpS > 0 and EmpSpv > 0 then post_f2=(EmpS + EmpSpv)/2;
	%do i = 1 %to %sysfunc(countw(&levelvars.));
		%let var=%scan(&levelvars.,&i.);
		%if %substr(&var.,%sysfunc(length(&var.)),1) = "S" %then %do;
			if post_f2 > 0 then post_&var.R = &var./post_f2;
		%end;
		%else %do;
			if post_eb2 > 0 then post_&var.R = &var./post_eb2;
		%end;
	%end;

proc sort data=postrates;
	by year quarter &classvars.;
run;

proc sort data=OUTPUTS.qwir_us_&postname. out=rates;
	by year quarter &classvars.;
run;

data merged_rates;
	merge postrates(in=_a)
              rates(in=_b);
	by year quarter &classvars.;
	if _a and _b;
	yyq=yyq(year, quarter);
	format yyq yyq6.;
run;

proc print data=merged_rates(where=(&where.) obs=50);
id yyq;
var EmpS EmpSpv post_f2 post_SepSR SepSR;
run;



ods pdf file="qa_rates_&postname..pdf";
%do i = 1 %to  %sysfunc(countw(&levelvars.));
	%let var=%scan(&levelvars.,&i.);
	proc sgplot data=merged_rates(where=(&where.));
		series x=yyq y=&var.R/markers
		   markerattrs=(color=dagray symbol='asterisk')
		   lineattrs=(color=blue )
		   legendlabel="NQWI computed rates";
		series x=yyq y=post_&var.R/markers
		   markerattrs=(color=dagray symbol='asterisk')
		   lineattrs=(color=red pattern=dash)
		   legendlabel="NQWI post rates";
                 title "&where.";
	run;
%end;
ods pdf close;
%mend;

%create_rates();

