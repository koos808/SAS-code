Data dependent;
input pre $ post $ F @@;
cards;
unfav fav 14 fav fav 6
unfav unfav 16 fav unfav 2
;
proc freq data=dependent;
weight F;
Table pre*post;
Exact Mcnem;
run;


Data lec8_6;
input pre $ post $ F @@;
cards;
yes yes 7 yes no 37
no yes 26 no no 15
;

proc freq data=lec8_6;
weight F;
Table pre*post;
Exact Mcnem;
run;


