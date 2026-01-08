CREATE TABLE IF NOT EXISTS StateInfo
(
StateInfoid uuid  PRIMARY KEY
,country uuid REFERENCES Country(Countryid) NULL
,statename Varchar(128) NULL
,statecode Varchar(128) NULL

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


