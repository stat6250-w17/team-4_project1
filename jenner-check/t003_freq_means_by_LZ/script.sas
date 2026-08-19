/* Adapted from STAT6250-01_w17-team-4_project1_data_analysis_by_LZ.sas
   Original used %include (branching on &SYSSCP.) to pull in
   STAT6250-01_w17-team-4_project1_data_preparation.sas from the same
   directory, which itself used PROC HTTP to fetch UCI_Credit_Card.csv from
   a raw.githubusercontent.com URL. Both are replaced below with the same
   inline PROC FORMAT + DATALINES block used in this bundle set's
   data-preparation bundle (28-row excerpt of the public, de-identified UCI
   "Default of Credit Card Clients" dataset). The three research-question
   PROC steps and their titles/footnotes are otherwise unchanged from LZ's
   original analysis. */

/* Adapted from STAT6250-01_w17-team-4_project1_data_preparation.sas
   Original loaded the UCI "Default of Credit Card Clients" dataset via
   PROC HTTP from a raw.githubusercontent.com URL. That network fetch is
   replaced below with a small inline DATALINES excerpt of the same public,
   de-identified UCI dataset (28 of the file's 30000 rows, same 25 columns)
   so the bundle is self-contained. The PROC FORMAT block, the nodupkey
   duplicate check, and the analytic-dataset build are otherwise unchanged. */

*PROC FORMAT steps;
proc format;
    value education_level
        1 = 'Graduate School'
        2 = 'University'
        3 = 'High School'
        4 = 'Other'
        5-6 = 'Unknown'
    ;
    value default_payment_next_month_bins
        0="Good Standing"
        1="Default"
    ;
    value gender_bins
        1="Male"
        2="Female"
    ;
    value marital_status_bins
        1="Married"
        2="Single"
        3="Others"
    ;
    value age_bins
        low-25="<25"
        25-35="25-35"
        35-45="35-45"
        45-55="45-55"
        55-65="55-65"
        65-high=">=65"
    ;
run;

* sample of the UCI_Credit_Card.csv rows shipped in the repo, inlined in
place of the original PROC HTTP + PROC IMPORT fetch;
data UCI_Credit_Card_raw;
    infile datalines dsd dlm=' ';
    input
        ID LIMIT_BAL SEX EDUCATION MARRIAGE AGE
        PAY_0 PAY_2 PAY_3 PAY_4 PAY_5 PAY_6
        BILL_AMT1 BILL_AMT2 BILL_AMT3 BILL_AMT4 BILL_AMT5 BILL_AMT6
        PAY_AMT1 PAY_AMT2 PAY_AMT3 PAY_AMT4 PAY_AMT5 PAY_AMT6
        default_payment_next_month
    ;
    datalines;
1 20000 2 2 1 24 2 2 -1 -1 -2 -2 3913 3102 689 0 0 0 0 689 0 0 0 0 1
2 120000 2 2 2 26 -1 2 0 0 0 2 2682 1725 2682 3272 3455 3261 0 1000 1000 1000 0 2000 1
3 90000 2 2 2 34 0 0 0 0 0 0 29239 14027 13559 14331 14948 15549 1518 1500 1000 1000 1000 5000 0
4 50000 2 2 1 37 0 0 0 0 0 0 46990 48233 49291 28314 28959 29547 2000 2019 1200 1100 1069 1000 0
5 50000 1 2 1 57 -1 0 -1 0 0 0 8617 5670 35835 20940 19146 19131 2000 36681 10000 9000 689 679 0
6 50000 1 1 2 37 0 0 0 0 0 0 64400 57069 57608 19394 19619 20024 2500 1815 657 1000 1000 800 0
7 500000 1 1 2 29 0 0 0 0 0 0 367965 412023 445007 542653 483003 473944 55000 40000 38000 20239 13750 13770 0
8 100000 2 2 2 23 0 -1 -1 0 0 -1 11876 380 601 221 -159 567 380 601 0 581 1687 1542 0
9 140000 2 3 1 28 0 0 2 0 0 0 11285 14096 12108 12211 11793 3719 3329 0 432 1000 1000 1000 0
10 20000 1 3 2 35 -2 -2 -2 -2 -1 -1 0 0 0 0 13007 13912 0 0 0 13007 1122 0 0
11 200000 2 3 2 34 0 0 2 0 0 -1 11073 9787 5535 2513 1828 3731 2306 12 50 300 3738 66 0
12 260000 2 1 2 51 -1 -1 -1 -1 -1 2 12261 21670 9966 8517 22287 13668 21818 9966 8583 22301 0 3640 0
13 630000 2 2 2 41 -1 0 -1 -1 -1 -1 12137 6500 6500 6500 6500 2870 1000 6500 6500 6500 2870 0 0
14 70000 1 2 2 30 1 2 2 0 0 2 65802 67369 65701 66782 36137 36894 3200 0 3000 3000 1500 0 1
15 250000 1 1 2 29 0 0 0 0 0 0 70887 67060 63561 59696 56875 55512 3000 3000 3000 3000 3000 3000 0
16 50000 2 3 3 23 1 2 0 0 0 0 50614 29173 28116 28771 29531 30211 0 1500 1100 1200 1300 1100 0
17 20000 1 1 2 24 0 0 2 2 2 2 15376 18010 17428 18338 17905 19104 3200 0 1500 0 1650 0 1
18 320000 1 1 1 49 0 0 0 -1 -1 -1 253286 246536 194663 70074 5856 195599 10358 10000 75940 20000 195599 50000 0
19 360000 2 1 1 49 1 -2 -2 -2 -2 -2 0 0 0 0 0 0 0 0 0 0 0 0 0
20 180000 2 1 2 29 1 -2 -2 -2 -2 -2 0 0 0 0 0 0 0 0 0 0 0 0 0
21 130000 2 3 2 39 0 0 0 0 0 -1 38358 27688 24489 20616 11802 930 3000 1537 1000 2000 930 33764 0
22 120000 2 2 1 39 -1 -1 -1 -1 -1 -1 316 316 316 0 632 316 316 316 0 632 316 0 1
23 70000 2 2 2 26 2 0 0 2 2 2 41087 42445 45020 44006 46905 46012 2007 3582 0 3601 0 1820 1
24 450000 2 1 1 40 -2 -2 -2 -2 -2 -2 5512 19420 1473 560 0 0 19428 1473 560 0 0 1128 1
219 110000 2 3 0 31 0 0 0 0 0 0 89989 84229 79288 73315 63818 63208 4000 5000 3000 3000 3000 8954 0
359 110000 2 4 2 24 0 0 0 0 0 0 83755 77431 79044 80631 82333 84462 3000 2900 2900 3000 3500 4000 0
48 150000 2 5 2 46 0 0 -1 0 0 -2 4463 3034 1170 1170 0 0 1013 1170 0 0 0 0 1
247 250000 2 2 1 75 0 -1 -1 -1 -1 -1 52874 1631 1536 1010 5572 794 1631 1536 1010 5572 794 1184 0
;
run;

* check raw Credit card dataset for duplicates with respect to its composite key;
proc sort
        nodupkey
        data= UCI_Credit_Card_raw dupout= UCI_Credit_Card_raw_dups
        out=_null_;
    by id;
run;

* build analytic dataset from default credit card dataset with the least
number of columns and minimal cleaning/transformation needed to address
research questions in corresponding data-analysis files. Named improper
excel variable name default.payment.next.month to SAS compliant
default_payment_next_month;
data UCI_Credit_Card_analytic_file;
    retain
        id
        age
        limit_bal
        sex
        marriage
        education
        default_payment_next_month
        bill_amt1-bill_amt6
    ;

    keep
        id
        age
        limit_bal
        sex
        marriage
        education
        default_payment_next_month
        bill_amt1-bill_amt6
    ;
    set UCI_Credit_Card_raw;
run;

*Data steps to build for analysis;

/*Prepares a dataset containing the mean of all bill statements
amounts*/
data UCI_CC_analytic_file_meanbill;
    set UCI_Credit_Card_analytic_file;
    meanbill = mean(bill_amt1-bill_amt6);
run;

title1
"Research Question: What percentage of clients are defaulting?"
;
title2
"Rationale: This would help to know how serious the credit card default is for the credit card company."
;
footnote1
"Based on the above output, 22.12% clients are defaulting, which is very high, the company is at high risk for losing revenue due to clients defaulting."
;
footnote2
"Further analysis to look for who are defaulting so that the company is able to take action to reduce loss due to clients defaulting."
;
*
Methodology: Use PROC freq to compute the percentage of default clients.
;
proc freq  data=UCI_Credit_Card_analytic_file;
    tables default_payment_next_month
        /nocum
    ;
    format default_payment_next_month default_payment_next_month_bins.; 
run;
title;
footnote;


title1
"Research Question: Which age groups of people are more likely to default?"
;
title2
"Rationale: This would help to know that if age is related to default and that what age range of clients are more likely to default."
;
footnote1
"Based on the above output, clients younger than 25 or older than 55 are most likely to default (26.6% clients default), and clients who are 25-35 years old are least likely to default (19.83% clients default)."
;
footnote2
"The output makes sense. Clients younger than 25 are mainly college students, and clients older than 55 are mainly retirees. They have low incomes but relatively high expenses. Clients who are 25-35 are careful with their credit because they need good credit to loan for houses and cars."
;
footnote3
"Further analysis to build models with multiple factors including age to predict who are going to default in next month is needed, so that the company has a full clear picture of who are defaulting and is able to take action to reduce loss due to clients defaulting."
;
*
Methodology: use proc format to group age, then use proc freq to compute
percentage of default for each age group.
;
proc freq data=UCI_Credit_Card_analytic_file;
    tables default_payment_next_month*age
        / missing nofreq nopercent norow 
    ;
    format 
        age age_bins. 
        default_payment_next_month default_payment_next_month_bins.
    ; 
run;
title;
footnote;


title1
"Research Question: How does the distribution of credit limit for default clients compare to that for standard clients?"
;
title2
"Rationale: This would help to know if credit limit is related to default."

footnote1
"Based on the above output, the distribution of credit limit for default clients is pretty much different form that for standard clients."
;
footnote2
"Credit limit for default clients(with median 100000) is much lower than that for standard clients(with median 150000)."
;
footnote3
"This output is not surprising. Credit limit is determined basically based on a client's credit history and income, so lower credit limit implies worse credit and lower income, then these clients are more likely to default." 
;
footnote4
"Further analysis to build models with multiple factors including credit limit to predict who are going to default in next month is needed, so that the company has a full clear picture of who are defaulting and is able to take action to reduce loss due to clients defaulting."
;
*
Methodolody: Compute five-number summaries by default_payment_next_month
;
* consider using regression for an inferential followup to this analysis;
proc means 
        min q1 median q3 max 
        data=UCI_Credit_Card_analytic_file
    ;
    class default_payment_next_month;
    var limit_bal;
    format default_payment_next_month default_payment_next_month_bins.; 
run;
title;
footnote;
