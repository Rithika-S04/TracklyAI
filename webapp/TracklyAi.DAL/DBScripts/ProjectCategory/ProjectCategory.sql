CREATE TABLE IF NOT EXISTS ProjectCategory
(
ProjectCategoryid uuid  PRIMARY KEY
,projectcategory Varchar(128) NULL
,projectcategorydescription Varchar(128) NULL

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


