/* source: data cleaning.sas, income block. Sample rows stand in for f2017.income and f2017.townships_code */
libname f2017 '.';

data f2017.townships_code;
input county $ townships $ code;
datalines;
A North 101
A South 102
B East 201
B West 202
;
run;

data f2017.income;
input county $ townships $ sum household_units;
datalines;
A North 5000000 100
A South 3000000 80
B East 4200000 120
B West 2500000 50
;
run;

proc sort data=f2017.income; by county townships; run;
proc sort data=f2017.townships_code; by county townships; run;

data f2017.income;

merge f2017.income(in=a) f2017.townships_code(in=b);
by county townships;
if a;
run;

proc means data=f2017.income noprint;
class code;
output out=f2017.income_sum sum=;
run;

data f2017.income_sum;
set f2017.income_sum;
if _TYPE_=0 then delete;
drop _TYPE_ _FREQ_ mean;
income_mean = sum/household_units;
run;

proc print data=f2017.income_sum; run;
