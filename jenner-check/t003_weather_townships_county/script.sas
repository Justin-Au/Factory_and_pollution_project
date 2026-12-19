/* source: data cleaning.sas, weather block. Sample rows stand in for f2017.weather3 */
libname f2017 '.';

data f2017.weather3;
input county $ townships $ code var1 precp temp;
datalines;
A North 101 1 10.5 22.1
A North 101 2 12.5 23.1
A South 102 3 8.0 21.0
B East 201 4 15.0 20.5
B West 202 5 9.5 19.8
B West 202 6 11.5 20.2
;
run;

proc means data=f2017.weather3 noprint;
class county townships;
output out=f2017.weather3_mean mean=;
run;

data f2017.weather_townships;
set f2017.weather3_mean;
if _TYPE_=0 or _TYPE_=1 or _TYPE_=2 then delete;
drop _TYPE_ _FREQ_ var1;
run;

data f2017.weather_county;
set f2017.weather3_mean;
if _TYPE_=0 or _TYPE_=1 or _TYPE_=3 then delete;
drop _TYPE_ _FREQ_ var1 code townships;
run;

proc print data=f2017.weather_townships; run;
proc print data=f2017.weather_county; run;
