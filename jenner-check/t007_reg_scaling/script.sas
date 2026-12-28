data sample;
input subject math emath @@;
cards;
1  39  65  2  43  78  3  20  51  4  64  81
5  57  90  6  47  85  7  28  75  8  75  98
9  34  56  10  52  76
;
run;

proc reg data=sample;
model emath=math;
output out=o1 p=predmath r=residual;
run;


proc reg data=o1;
model emath=math/STB;
run;

proc reg data=o1;
model emath=math/CLB;
run;

data o2;
set o1;
tenmath=10*math;
tenemath=10*emath;
run;

proc reg data=o2;
model emath=tenmath;
run;

proc reg data=o2;
model tenemath=math;
run;

proc reg data=o2;
model tenemath=tenmath;

