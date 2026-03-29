/* Readin NQWI */

%include "config.sas";

%macro readfiles(name=,type=,rtype=);
filename input pipe "gunzip -c &inputs./DVD-&type./&name..csv.gz";

/*
%let saswork=%sysfunc(pathname(WORK));
x gunzip -c &inputs./DVD-&type./&name..csv.gz > &saswork./&name..csv;
*/

/* proc import out=tmp datafile="&saswork./&name..csv"; */
             data OUTPUTS.&name.    ;
             %let _EFIERR_ = 0; /* set the ERROR detection macro variable */
             infile input delimiter = ',' MISSOVER DSD lrecl=32767 firstobs=2 ;
                informat periodicity $1. ;
                informat seasonadj $1. ;
                informat geo_level $1. ;
                informat geography $8. ;
                informat ind_level $1. ;
                informat industry $5. ;
                informat ownercode $3. ;
                informat sex $1. ;
                informat agegrp $3. ;
                informat race $2. ;
                informat ethnicity $2. ;
                informat education $2. ;
                informat firmage $1. ;
                informat firmsize $1. ;
             input
                        periodicity $
                        seasonadj $
                        geo_level $
                        geography $
                        ind_level $
                        industry $
                        ownercode $
                        sex $
                        agegrp $
                        race $
                        ethnicity $
                        education $
                        firmage $
                        firmsize $
                        year
                        quarter
%if ( "&rtype." = "levels" ) %then %do;
                        Emp
                        EmpEnd
                        EmpS
                        EmpTotal
                        EmpSpv
                        HirA
                        HirN 
                        HirR 
                        Sep
                        HirAEnd
                        SepBeg
                        HirAEndRepl
                        HirAEndR
                        SepBegR
                        HirAEndReplR
                        HirAS
                        HirNS
                        SepS
                        SepSnx 
                        TurnOvrS 
                        FrmJbGn
                        FrmJbLs
                        FrmJbC 
                        FrmJbGnS
                        FrmJbLsS
                        FrmJbCS 
                        EarnS
                        EarnBeg
                        EarnHirAS
                        EarnHirNS
                        EarnSepS
                        Payroll
                        sEmp
                        sEmpEnd
                        sEmpS
                        sEmpTotal
                        sEmpSpv
                        sHirA
                        sHirN
                        sHirR
                        sSep
                        sHirAEnd
                        sSepBeg
                        sHirAEndRepl
                        sHirAEndR
                        sSepBegR
                        sHirAEndReplR
                        sHirAS
                        sHirNS
                        sSepS
                        sSepSnx
                        sTurnOvrS
                        sFrmJbGn
                        sFrmJbLs
                        sFrmJbC
                        sFrmJbGnS
                        sFrmJbLsS
                        sFrmJbCS
                        sEarnS
                        sEarnBeg
                        sEarnHirAS
                        sEarnHirNS
                        sEarnSepS
                        sPayroll
%end; /* end levels */
%if ( "&rtype." = "rates" ) %then %do;
                        HirAR
                        HirNR 
                        HirRR 
                        SepR
                        HirAEndR
                        SepBegR
                        HirAsR
                        HirNsR
                        SepSR
                        SepSnxR 
                        TurnOvrSR 
                        FrmJbGnR
                        FrmJbLsR
                        FrmJbCR 
                        HirAEndReplR
                        FrmJbGnSR
                        FrmJbLsSR
                        FrmJbCSR 
%end;
            ;
            if _ERROR_ then call symputx('_EFIERR_',1);  /* set ERROR detection macro variable */
            run;

run;
%mend;


%macro readfiles_r(name=,type=);
filename input pipe "gunzip -c &inputs./DVD-&type./&name..csv.gz";


%let saswork=%sysfunc(pathname(WORK));
x gunzip -c &inputs./DVD-&type./&name..csv.gz > &saswork./&name..csv;


proc import out=tmp datafile="&saswork./&name..csv"; 
run;
%mend;

%readfiles(name=qwi_us_sa_f_gn_ns_op_u,type=sa_f,rtype=levels);
%readfiles(name=qwir_us_sa_f_gn_ns_op_u,type=sa_f,rtype=rates);


