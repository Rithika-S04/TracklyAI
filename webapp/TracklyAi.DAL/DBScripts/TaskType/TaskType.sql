CREATE TABLE IF NOT EXISTS TaskType
(
TaskTypeid uuid  PRIMARY KEY
,tasktypename Varchar(128) NULL
,tasktypedescription Varchar(128) NULL

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


