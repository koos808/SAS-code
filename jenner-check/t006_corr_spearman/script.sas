/* proc import of lec9-corr.csv replaced by a data step with the same 15 rows */
data corr;
input student SAT Finalexam Xrank Yrank;
cards;
1 595 68 4 1
2 520 55 8 7
3 715 65 1 2
4 405 42 14 12
5 680 64 2 3
6 490 45 11 10
7 565 56 6.5 5.5
8 580 59 5 4
9 615 56 3 5.5
10 435 42 13 12
11 440 38 12 14
12 515 50 9 9
13 380 37 15 15
14 510 42 10 12
15 565 53 6.5 8
;
run;
proc print data=corr;
run;

proc corr data=corr;
run;

proc corr data=corr spearman;
var xrank yrank;
run;
