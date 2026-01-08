CREATE TABLE IF NOT EXISTS EnvironmentList
(
EnvironmentListid uuid  PRIMARY KEY
,environment Varchar(128) NULL
,environmentdescription Varchar(256) NULL

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


