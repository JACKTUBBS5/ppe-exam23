options center nodate pagesize=120 ls=80;



title 'Binge Drinking US 18-25 by gender';
data binge; set ldata.binge_drinking; 
drop var4; run;

proc sgplot data=binge;
scatter y=female x=year;
reg y=female x=year;
run;

proc sgplot data=binge;
scatter y=male x=year;
reg y=male x=year;
run;

data new_binge; set binge;
gender = 'male';   percent = male; output;
gender = 'female'; percent = female; output;
drop male female;
run;

proc sgplot data=new_binge;
scatter y=percent x=year;
reg y=percent x=year/ group=gender;
run;
