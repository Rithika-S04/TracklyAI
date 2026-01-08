CREATE TABLE IF NOT EXISTS ProjectType
(
ProjectTypeid uuid  PRIMARY KEY
,projecttype Varchar(128) NULL
,projecttypedescription Varchar(128) NULL

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


