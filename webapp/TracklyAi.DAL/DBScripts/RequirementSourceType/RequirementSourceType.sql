CREATE TABLE IF NOT EXISTS RequirementSourceType
(
RequirementSourceTypeid uuid  PRIMARY KEY
,sourcetype Varchar(128) NULL
,sourcetypedescription text NULL

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


