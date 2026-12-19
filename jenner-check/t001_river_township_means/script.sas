/* source: data cleaning.sas, river block. Sample rows stand in for f2017.river */
libname f2017 '.';

data f2017.river;
input code station_number county $ arsenic copper zinc river_pollution_index;
datalines;
100 1 A 0.5 1.2 3.0 2.1
100 1 A 0.7 1.4 3.2 2.3
100 2 A 0.6 1.1 2.8 .
200 3 B 1.1 0.9 4.0 3.5
200 3 B 0.9 1.0 4.2 3.1
200 4 B 1.0 1.3 3.9 2.9
300 5 C 0.4 0.8 2.5 1.8
;
run;

proc means data=f2017.river noprint;
class code station_number;
output out=f2017.river_mean mean=;
run;

data f2017.river_townships_mean;
set f2017.river_mean;
if _TYPE_=0 then delete;
if _TYPE_=1 then delete;
if _TYPE_=3 then delete;
drop _TYPE_ _FREQ_ station_number;
run;

data f2017.river_stations_mean;
set f2017.river_mean;
if _TYPE_=0 then delete;
if _TYPE_=2 then delete;
if _TYPE_=1 then delete;
drop _TYPE_ _FREQ_;
run;

proc freq data=f2017.river_stations_mean;
table river_pollution_index;
run;

data f2017.river_stations_mean;
set f2017.river_stations_mean;
if river_pollution_index=. then delete;
run;

proc print data=f2017.river_townships_mean; run;
proc print data=f2017.river_stations_mean; run;
