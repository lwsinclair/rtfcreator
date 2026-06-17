/* Bundle t002_rtfcreator_argparse
   Source: macros/rtfcreator.sas  (%rtfcreator)
   Exercises the macro's argument layer verbatim: the required-argument
   guard, the COLNUM-vs-VARLST/JUSTLST/WIDTHLST count check, and the
   DATA _null_ loop that SCANs each list and writes per-column VARi / JSTi
   / WIDi macro variables via CALL SYMPUTX(CATS(...)). %put _LOCAL_ then
   prints the resolved column map. Driven by the README Example A call. */

%macro rtfCreator(
DS=
,COLNUM  =
,VARLST  =
,JUSTLST =
,WIDTHLST=
,HEAD_VJUST=top
,OUTFILE=
,PAGEVAR=DUMMY_PAGE
,LINEVAR=DUMMY_VAR
,STYLENAM=
,TBLHEAD=
,TBLFOOT=
);

%****************;
%**** Check argument;
%****************;
%if (0 =  %sysfunc(countw("&DS.")))   
 or (0 =  %sysfunc(countw("&COLNUM.")))  
 or (0 =  %sysfunc(countw("&VARLST.")))  
 or (0 =  %sysfunc(countw("&JUSTLST.")))  
 or (0 =  %sysfunc(countw("&WIDTHLST."))) %then %do; 
  %put ERROR:  The required argument is null.;
  %put ERROR:  &=COLNUM ;
  %put ERROR:  &=VARLST;
  %put ERROR:  &=JUSTLST ;
  %put ERROR:  &=WIDTHLST ;
  %put ERROR:  The rtfCreator macro has been terminated.;
  %abort;
%end;
%if ^(&COLNUM. eq %sysfunc(countw("&VARLST.")) and &COLNUM. eq %sysfunc(countw("&JUSTLST.")) and &COLNUM. eq %sysfunc(countw("&WIDTHLST."))) %then %do;
  %put ERROR: Argument-count mismatch detected. ;
  %put ERROR:  &=COLNUM ;
  %put ERROR:  &=VARLST;
  %put ERROR:  &=JUSTLST ;
  %put ERROR:  &=WIDTHLST ;
  %put ERROR:  The rtfCreator macro has been terminated.;
  %abort;
%end;

%****************;
%**** Create a macro variable from an argument;
%****************;
data _null_;

  do i=1 to &COLNUM.;
    put "---Column:" i "-----";
    %**** VAR LIST;
    tempVAR=scan("&VARLST.",i);
    call symputx(cats("VAR",i),tempVAR,"L");
    put "VARIABLE=" tempVAR;
    %**** Justyfy LIST;
    tempJST=scan("&JUSTLST.",i);
    call symputx(cats("JST",i),tempJST,"L");
    put "JUSTIFY=" tempJST;
    %**** width LIST;
    tempWID=scan("&WIDTHLST.",i);
    call symputx(cats("WID",i),tempWID,"L");
    put "WIDTH=" tempWID;
  end;
  stop;
run;
%put _LOCAL_;

%mend rtfCreator;

** Example A  -- Simply Table;
%rtfcreator(DS=sashelp.class
,COLNUM  =2
,VARLST  =name sex 
,JUSTLST =Left Center
,WIDTHLST=300 150 
);
