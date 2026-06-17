/* Bundle t001_rtfdefine_layout
   Source: macros/rtfddefine.sas  (%rtfdefine)
   Exercises the macro's page-layout resolution: the LANDSCAPE / PORTRAIT
   branching, the invalid-LAYOUT fallback WARNING, and the OPTIONS that
   each branch sets (papersize / orientation / margins). The PROC TEMPLATE
   DEFINE STYLE block from the source is included in its no-slash form so the
   style template is still defined and the macro runs end to end. */

%macro rtfdefine(LAYOUT=PORTRAIT,STYLENAM=STUDY_RTF,font=MS Mincho, font_size=8pt);
%** set layout ;
%if %upcase(&LAYOUT.)=LANDSCAPE %then %do;
%put Page style: LANDSCAPE - A4 -Margin is Top2.5cm Left-Right-Bottom-1.0cm;
options
nodate nonumber
papersize="A4"
orientation=landscape
topmargin   =2.5cm
bottommargin=1.0cm
leftmargin  =1.0cm
rightmargin =1.0cm
;
%end;
%if %upcase(&LAYOUT.) ne LANDSCAPE %then %do;
%if %upcase(&LAYOUT.) ne PORTRAIT %then %put WARNING: Parameter LAYOUT is not "LANDSCAPE" or "PORTRAIT". Create layout is PORTRAIT;
%put Page style: PORTRAIT - A4 -Margin is Left2.5cm Right-Top-Bottom-1.0cm;
options
nodate nonumber
papersize="A4"
orientation=portrait
topmargin   =1.0cm
bottommargin=1.0cm
leftmargin  =2.5cm
rightmargin =1.0cm
;
%end;
%** Template ;
proc template;
define style &STYLENAM.;
parent = Styles.rtf;
end;
run;
%put Create style -- &STYLENAM. - template style;
%mend rtfdefine;

/* default = PORTRAIT */
%rtfdefine();

/* explicit LANDSCAPE */
%rtfdefine(LAYOUT=LANDSCAPE);

/* invalid value falls back to PORTRAIT with a WARNING */
%rtfdefine(LAYOUT=Diagonal);
