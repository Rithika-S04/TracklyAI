CREATE TABLE IF NOT EXISTS Currency
(
Currencyid uuid  PRIMARY KEY
,country uuid REFERENCES Country(Countryid) NULL
,currencyname Varchar(128) NULL
,currencycode Varchar(128) NULL

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


