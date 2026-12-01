options obs=100; /* cap input rows for the captured run */
libname t1 "%sysfunc(pathname(work))";
options validvarname=v7;
/* stand-in rows with the TSAClaims2002_2017.csv column layout, replacing the proc import of the full file */
data t1.claims_cleaned;
  infile datalines dsd truncover;
  input Claim_Number :$12. Incident_Date :date9. Date_Received :date9. Claim_Type :$30. Claim_Site :$30.
        Disposition :$30. Close_Amount :comma12.2 Item_Category :$30. Airport_Code :$4. Airport_Name :$40.
        County :$20. City :$20. State :$2. StateName :$20.;
  format Incident_Date Date_Received date9.;
datalines;
2002001,05JAN2002,20JAN2002,Passenger Property Loss/Personal Injur,Checked Baggage,Approve in Full,45.50,Clothing,HNL,Honolulu Intl,Honolulu,Honolulu,HI,HAWAII
2002002,10FEB2003,15FEB2003,Property Damage,Checked Baggage,Deny,0,Luggage,LAX,Los Angeles Intl,Los Angeles,Los Angeles,CA,california
2002003,03MAR2004,01MAR2004,Passenger Property Loss,Checked Baggage,Settle,120.00,Electronics,JFK,John F Kennedy Intl,Queens,New York,NY,New York
2002004,12APR2005,30APR2005,Passenger Property Loss/Personal Injur,Checkpoint,Approve in Full,75.25,Jewelry,HNL,Honolulu Intl,Honolulu,Honolulu,hi,Hawaii
2002005,22MAY2006,02JUN2006,-,-,-,10.00,Cameras,OGG,Kahului,Maui,Kahului,HI,HAWAII
2002006,01JUN2007,10JUN2007,Property Damage,Other,Closed: Canceled,0,Luggage,ORD,Ohare Intl,Cook,Chicago,IL,Illinois
2002007,15JUL2008,25JUL2008,Employee Loss (MPCECA),Checkpoint,Closed: Contractor Claim,33.00,Clothing,LAX,Los Angeles Intl,Los Angeles,Los Angeles,CA,CALIFORNIA
2002008,,05AUG2009,Property Damage,Checked Baggage,Deny,0,Luggage,JFK,John F Kennedy Intl,Queens,New York,NY,NEW YORK
2002009,09SEP2010,19SEP2010,Passenger Property Loss,Checked Baggage,Approve in Full,210.00,Electronics,HNL,Honolulu Intl,Honolulu,Honolulu,HI,Hawaii
2002010,11OCT2011,21OCT2011,Property Damage,Checked Baggage,Settle,60.00,Luggage,OGG,Kahului,Maui,Kahului,HI,HAWAII
2002011,02NOV2012,12NOV2012,Passenger Property Loss/Personal Injur,Checkpoint,Deny,0,Clothing,ORD,Ohare Intl,Cook,Chicago,IL,Illinois
2002012,14DEC2013,20DEC2013,Property Damage,Motor Vehicle,Approve in Full,300.00,Vehicle,LAX,Los Angeles Intl,Los Angeles,Los Angeles,CA,California
2002013,07JAN2014,17JAN2014,Passenger Property Loss,Checked Baggage,Settle,88.80,Electronics,HNL,Honolulu Intl,Honolulu,Honolulu,HI,Hawaii
2002014,19FEB2015,01MAR2015,Property Damage,Checkpoint,Approve in Full,150.00,Luggage,JFK,John F Kennedy Intl,Queens,New York,NY,New York
2002015,28MAR2016,05APR2016,Passenger Property Loss,Checked Baggage,Deny,0,Cameras,HNL,Honolulu Intl,Honolulu,Honolulu,HI,Hawaii
2002016,16APR2017,26APR2017,Property Damage,Other,Settle,95.00,Luggage,OGG,Kahului,Maui,Kahului,HI,HAWAII
2002017,10MAY2018,20MAY2018,Property Damage,Checked Baggage,Deny,0,Luggage,ORD,Ohare Intl,Cook,Chicago,IL,Illinois
2002018,13JUN2009,23JUN2009,Passenger Property Loss,Checkpoint,Approve in Full,55.00,Clothing,LAX,Los Angeles Intl,Los Angeles,Los Angeles,CA,California
2002018,13JUN2009,23JUN2009,Passenger Property Loss,Checkpoint,Approve in Full,55.00,Clothing,LAX,Los Angeles Intl,Los Angeles,Los Angeles,CA,California
2002019,01AUG2012,05AUG2012,Passenger Property Loss/Personal Injur,Checked Baggage,Settle,70.00,Jewelry,HNL,Honolulu Intl,Honolulu,Honolulu,HI,Hawaii
2002020,23SEP2014,03OCT2014,Property Damage,Checkpoint,Deny,0,Luggage,JFK,John F Kennedy Intl,Queens,New York,NY,New York
;
run;
