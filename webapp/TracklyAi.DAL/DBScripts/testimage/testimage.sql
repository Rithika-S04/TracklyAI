CREATE TABLE IF NOT EXISTS testimage
(
testimageid uuid  PRIMARY KEY
,tenantid uuid NULL
,viewertenantids Jsonb  NULL
,testany Varchar(4000) NOT NULL
,testimage Varchar(4000) NOT NULL
,testdocumet Varchar(4000) NOT NULL
,testaudio Varchar(4000) NOT NULL
,testvideo Varchar(4000) NOT NULL
,testcamere Varchar(4000) NOT NULL

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


