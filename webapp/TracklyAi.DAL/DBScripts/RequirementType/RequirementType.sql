CREATE TABLE IF NOT EXISTS RequirementType
(
RequirementTypeid uuid  PRIMARY KEY
,requirementtype Varchar(128) NULL
,requirementtypedescription text NULL

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


