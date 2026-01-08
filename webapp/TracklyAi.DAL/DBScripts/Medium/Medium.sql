CREATE TABLE IF NOT EXISTS Medium
(
Mediumid uuid  PRIMARY KEY
,mediumname Varchar(128) NULL
,mediumcode Varchar(128) NULL
,mediumdescription Varchar(128) NULL

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


