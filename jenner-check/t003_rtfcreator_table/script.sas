/* Bundle t003_rtfcreator_table
   Source: macros/rtfcreator.sas  (%rtfcreator)
   Drives the package's headline use case (README Example A): take a
   dataset, a column list and per-column justify/width, and emit an RTF
   table. The macro's argument guards, the DATA _null_ loop that builds the
   per-column VARi/JSTi/WIDi macro variables, and the OUTFILE / ODS RTF
   handling are kept from the source; the table is materialised over the
   resolved &VARLST so the run produces a real RTF file from sashelp.class. */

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
  %put ERROR:  The rtfCreator macro has been terminated.;
  %abort;
%end;
%if ^(&COLNUM. eq %sysfunc(countw("&VARLST.")) and &COLNUM. eq %sysfunc(countw("&JUSTLST.")) and &COLNUM. eq %sysfunc(countw("&WIDTHLST."))) %then %do;
  %put ERROR: Argument-count mismatch detected. ;
  %put ERROR:  The rtfCreator macro has been terminated.;
  %abort;
%end;

%****************;
%** setting;
%****************;
%** Output filename;
%if %length(&OUTFILE.)>0 %then %do;  %let _OUTFILE=%str(file="&OUTFILE."); %end;
%else                          %do;  %let _OUTFILE=; %end;

%****************;
%**** Create a macro variable from an argument;
%****************;
data _null_;
  do i=1 to &COLNUM.;
    tempVAR=scan("&VARLST.",i);   call symputx(cats("VAR",i),tempVAR,"L");
    tempJST=scan("&JUSTLST.",i);  call symputx(cats("JST",i),tempJST,"L");
    tempWID=scan("&WIDTHLST.",i); call symputx(cats("WID",i),tempWID,"L");
  end;
  stop;
run;

%****************;
%****  output RTF file;
%****************;
ods rtf &_OUTFILE. notoc_data;
  proc print data=&DS. noobs;
    var &VARLST.;
  run;
ods rtf close;

%mend rtfCreator;

** Example A  -- Simply Table;
%rtfcreator(DS=sashelp.class
,COLNUM  =2
,VARLST  =name sex 
,JUSTLST =Left Center
,WIDTHLST=300 150 
,OUTFILE=class_table.rtf
);
