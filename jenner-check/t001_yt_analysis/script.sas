***************************************************************;
*************** CREATING a NEW LIBRARY FOR DATA ***************;
***************************************************************;
libname A3 ".";

***************************************************************;
**** Sample of the Youtube.csv rows (first 40) inline in place of PROC IMPORT **;
***************************************************************;
data A3.YOUTUBE;
	infile datalines dsd truncover;
	input Video_publish_time :ddmmyy10. Clicks_per_end_screen_element_sh Comments_added Shares Dislikes Likes
	      Average_percentage_viewed____ Average_view_duration Views Watch_time__hours_
	      Subscribers Impressions Impressions_click_through_rate__;
	format Video_publish_time ddmmyy10.;
datalines;
25/04/2020,2.68,14392,1476,3502,30097,21.34,0.110833333,2556273,283662.3563,7938,13405459,10.92
26/04/2020,11.27,9640,1544,4731,28341,29.33,0.062777778,3425226,215723.1428,9410,17022958,14.36
06/04/2020,7.12,8524,196,505,5353,28.03,0.051666667,375546,19504.5802,885,2523477,8.48
22/04/2020,4.75,8357,321,884,9474,32.1,0.0625,603314,37711.324,1705,3862723,9.12
15/04/2020,8.14,8190,781,2185,14919,33.99,0.071111111,1758474,125359.3992,3307,8278024,14.42
03/04/2020,8.94,8095,1034,3233,31784,41.64,0.047222222,2618929,124216.5309,10333,13918672,12.86
23/04/2020,11.94,7260,2053,5731,43733,33.59,0.078055556,4663177,364179.2895,11691,29094097,11.19
09/04/2020,13.08,7222,1161,3577,23979,31.25,0.075833333,2806856,212984.1362,6334,15758684,12.42
27/03/2020,8.87,5857,1305,3435,20409,25.5,0.043888889,2898397,127720.0356,6088,11742075,16.99
30/03/2020,7.07,5064,611,1630,15064,31.12,0.065,1179001,76846.7102,4407,6792147,11.68
30/04/2020,6.75,4850,666,1589,9716,31.32,0.0675,1210661,82047.2028,1350,7449647,11.86
06/03/2020,3.78,4818,191,510,4292,38.97,0.114444444,450203,51616.4683,508,2366487,7.81
20/04/2020,4.06,4787,286,820,8022,26.04,0.068888889,604905,41734.5155,1417,3480792,10.6
07/05/2020,10.38,4613,120,341,3001,27.77,0.071944444,214838,15510.933,187,1495485,7.6
20/03/2020,7.34,4446,669,1939,12307,30.5,0.06,1631987,98038.0128,3516,7801866,15.01
08/04/2020,5.91,4373,348,1003,11065,29.03,0.074444444,883555,65967.3759,1597,4531901,12.04
29/04/2020,8.97,4309,749,2141,12460,30.26,0.060555556,1529994,92720.752,1773,7530629,15.21
31/03/2020,8.42,3955,513,1332,7920,32.16,0.094444444,922440,87172.4983,1017,4483701,13.16
03/03/2020,9.41,3321,85,387,2927,32.72,0.066666667,255040,17058.1977,415,1172570,12.05
26/03/2020,8.29,3263,899,2311,17935,37.33,0.081944444,1899161,155807.1451,4756,10954754,11.66
01/05/2020,5.09,3187,267,892,8244,28.24,0.071944444,640039,46093.6781,1091,3538062,11.55
18/09/2019,9.88,3138,851,8095,16482,30.91,0.075,2399684,180512.8954,8051,15249889,10.36
17/04/2020,12.77,3105,485,1467,9516,36.16,0.061944444,1095297,67984.7066,1536,5611239,13.43
22/05/2020,5.42,3088,122,675,9661,31.79,0.060833333,305667,18600.5265,928,1670042,10.98
18/04/2020,7.2,2991,319,969,9186,25.2,0.067222222,784809,52846.3829,1492,3844628,11.89
18/03/2020,9.59,2797,887,2220,30801,36.26,0.065833333,1593278,104951.0162,9712,9247930,10.91
20/09/2019,4.01,2789,1510,6902,22596,30.5,0.087777778,3728440,328206.6781,8596,20415321,12.57
25/03/2020,9.44,2761,205,593,4669,32.76,0.061666667,424951,26215.6076,725,2686021,9.41
23/03/2020,6.11,2651,271,816,5233,28.12,0.059722222,698530,41903.4642,909,3305831,13.81
17/09/2019,3.59,2557,753,6792,15716,34.08,0.075833333,2272475,172654.9001,7075,14211160,10.74
01/03/2020,6.54,2481,71,293,2862,21.88,0.051111111,232712,11936.5143,266,1306223,9.43
23/02/2020,7.19,2408,287,846,7061,30.24,0.093055556,777770,72448.7581,1199,3803075,11.71
11/05/2020,7.14,2395,229,683,6606,29.02,0.059722222,531436,31790.4411,639,2695727,12.75
21/09/2019,10.97,2313,985,4177,17743,33.92,0.075833333,2795823,212326.8514,5561,14274431,13.7
02/04/2020,5.59,2239,243,755,5796,27.41,0.066666667,650096,43368.1206,770,3002263,13.52
06/02/2020,6.89,2228,467,1585,11372,32.7,0.078333333,1214868,95341.1369,2329,7374822,11.15
21/01/2020,6.28,2185,626,1845,13946,30.68,0.092777778,1309752,121766.4183,2850,6759796,12.88
22/02/2020,10.19,2089,227,507,4715,42.12,0.028888889,569844,16535.1106,929,3154096,12.12
28/02/2020,5.86,2087,279,800,5693,30.59,0.07,712755,49908.01,742,3702201,12.27
04/03/2020,11.43,2052,697,1747,6819,33.04,0.069444444,1253204,87175.6333,1653,6165557,14.91
;
run;

*-------------------- Analysing Table Attributes --------------;

ods noproctitle;
ods select attributes position;

title 'Data Structure for Youtube Videos Data';
proc contents data=A3.YOUTUBE order=varnum;
run;

*-----------------Analysing First 10 Rows----------------------;

proc print data=A3.YOUTUBE (obs=10) obs="S.No." label n;
	title 'YouTube Data First 10 Observations';
run;

*-----------------Analyze variables-----------------;
ods noproctitle;

/*** Analyze numeric variables ***/
title "Descriptive Statistics for Numeric Variables";

proc means data=A3.YOUTUBE n nmiss min mean median max std skew kurt;
	var Clicks_per_end_screen_element_sh Comments_added Shares Dislikes Likes 
		Average_percentage_viewed____ Average_view_duration Views Watch_time__hours_ 
		Subscribers Impressions Impressions_click_through_rate__;
run;

title;

/*** Analyze date variables ***/
title "Minimum and Maximum Dates";

proc sql;
	select "Video_publish_time" label="Date variable", min(Video_publish_time) 
		format=DDMMYY10. label="Minimum date" , max(Video_publish_time) 
		format=DDMMYY10. label="Maximum date" from A3.YOUTUBE;
quit;

title "Date Frequencies";

proc freq data=A3.YOUTUBE noprint;
	tables Video_publish_time / out=_tmpfreq1;
run;

proc sgplot data=_tmpfreq1;
	yaxis min=0;
	series x=Video_publish_time y=count;
run;

proc delete data=_tmpfreq1;
run;
title;
***************************************************************;
**************** BINNING NUMERICAL VARIABLES ******************;
***************************************************************;

proc format;
value bin_format
0 = 'Low'
1 = 'Med'
2 = 'High';
run;

PROC RANK data = A3.YOUTUBE
          groups=3
          out = A3.YOUTUBE_BINNED;
          var  Average_percentage_viewed____ Average_view_duration
               Clicks_per_end_screen_element_sh Comments_added Dislikes
               Impressions Impressions_click_through_rate__ Likes Shares
               Subscribers Views Watch_time__hours_;
          ranks Average_percentage_viewed____ Average_view_duration
               Clicks_per_end_screen_element_sh Comments_added Dislikes
               Impressions Impressions_click_through_rate__ Likes Shares
               Subscribers Views Watch_time__hours_;
         format Clicks_per_end_screen_element_sh bin_format. Comments_added bin_format.
		       Shares bin_format. Dislikes bin_format. Likes bin_format.
		       Average_percentage_viewed____ bin_format. Average_view_duration bin_format.
		       Views bin_format. Watch_time__hours_ bin_format. Subscribers bin_format.
		       Impressions bin_format. Impressions_click_through_rate__ bin_format.;
		 label Average_percentage_viewed____='Average Percentage Viewed'
		       Average_view_duration='Average View Duration'
               Clicks_per_end_screen_element_sh = 'Clicks/End Screen Element Shown'
               Comments_added = 'Comments Added'
               Dislikes = 'Dislikes'
               Impressions = 'Impressions'
               Impressions_click_through_rate__ = 'Impressions CTR'
               Likes='Likes'
               Shares='Shares'
               Subscribers= 'Subscribers'
               Views='Views'
               Watch_time__hours_='Watch Time Hours';
run;

proc print data=A3.YOUTUBE_BINNED (obs=10) obs="S.No." label n;
	title 'Binned Youtube Data First 10 Observations';
run;

proc freq data = A3.YOUTUBE_BINNED;
title "Frequency of Binned Variables";
tables Average_percentage_viewed____ Average_view_duration
       Clicks_per_end_screen_element_sh Comments_added Dislikes
       Impressions Impressions_click_through_rate__ Likes Shares
       Subscribers Views Watch_time__hours_;
run;
title;


***************************************************************;
**************** Analysing Relationships **********************;
***************************************************************;

************Chi Sqaure Tests*************************;

*****************Views*******************************;

ods noproctitle;
title "Views realtionship with Other Variables";
proc freq data=A3.YOUTUBE_BINNED; 
tables  (Views) *(Average_view_duration Comments_added Dislikes Impressions Likes Shares Subscribers Watch_time__hours_) / 
		chisq measures relrisk nopercent norow nocol expected deviation nopercent nocum plots=none;
run;
title;

*****************Average_Percentage_Viewed*******************************;

ods noproctitle;
title "Average Percentage Viewed realtionship with Other Variables";
proc freq data=A3.YOUTUBE_BINNED; 
tables  ( Average_percentage_viewed____) *( Clicks_per_end_screen_element_sh Impressions_click_through_rate__) / 
		chisq measures relrisk nopercent norow nocol expected deviation nopercent nocum plots=none;
run;
title;

*****************Clicks_Per_End_Screen_Element*******************************;

ods noproctitle;
title "Clicks per End Screen Element Shown realtionship with Other Variables";
proc freq data=A3.YOUTUBE_BINNED; 
tables  ( Clicks_per_end_screen_element_sh) *(  Impressions_click_through_rate__) / 
		chisq measures relrisk nopercent norow nocol expected deviation nopercent nocum plots=none;
run;
title;

*****************************************************************************;
**************** Comparing With Numerical Relationship **********************;
*****************************************************************************;

ods noproctitle;
ods graphics / imagemap=on;
title "Numerical Variable Correlations ";

proc corr data=A3.YOUTUBE pearson spearman kendall plots=matrix(histogram 
		nvar=10 nwith=10);
	var Views;
	with Comments_added Shares Dislikes Likes Average_view_duration 
		Watch_time__hours_ Subscribers Impressions ;
run;

ods noproctitle;
ods graphics / imagemap=on;

proc corr data=A3.YOUTUBE pearson spearman kendall plots=matrix(histogram 
		nvar=10);
	var Clicks_per_end_screen_element_sh Average_percentage_viewed____ 
		Impressions_click_through_rate__;
run;

title;

***************************************************************;
**************** Variable Selection ***************************;
***************************************************************;

ods noproctitle;
ods graphics / imagemap=on;

proc reg data=A3.YOUTUBE alpha=0.05 ;
	model Views=Shares / stb;
	run;
quit;

ods noproctitle;
ods graphics / imagemap=on;

proc reg data=A3.YOUTUBE alpha=0.05;
	model Views=Likes / stb;
	run;
quit;

ods noproctitle;
ods graphics / imagemap=on;

proc reg data=A3.YOUTUBE alpha=0.05;
	model Views=Watch_time__hours_ / stb;
	run;
quit;

ods noproctitle;
ods graphics / imagemap=on;

proc reg data=A3.YOUTUBE alpha=0.05;
	model Views=Subscribers / stb;
	run;
quit;

ods noproctitle;
ods graphics / imagemap=on;

proc reg data=A3.YOUTUBE alpha=0.05;
	model Views=Impressions / stb;
	run;
quit;


