data twosample;
input faculty $ policy $ f @@;
cards;
tenured support 86 tenured nosupport 19
nonten support 82 nonten nosupport 13
;
proc freq data=twosample;
table faculty*policy/chisq expected;
weight f;
run;

data twosample2;
input faculty $ benefit $ f @@;
cards;
tenured retirement 68 tenured disability 17 tenured hospital 8 tenured medical 12
nonten retirement 22 nonten disability 9 nonten hospital 44 nonten medical 20
;
proc freq data=twosample2;
table faculty*benefit/chisq expected;
weight f;
run;


