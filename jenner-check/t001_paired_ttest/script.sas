data alcohol;
input alcohol noalcohol;
cards;
46 33
51 41
41 29
32 18
37 26
48 40
37 23
36 25
38 28
30 21
42 31
43 36
53 39
38 27
47 38
36 19
33 22
36 24
42 33
54 42
36 27
48 35
46 34
33 22
48 36
54 39
43 29
50 37
;

proc print data=alcohol;
run;

proc ttest data=alcohol alpha=0.01;
paired alcohol*noalcohol;
run;

