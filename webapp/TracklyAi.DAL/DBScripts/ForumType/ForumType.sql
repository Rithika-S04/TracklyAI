CREATE TABLE IF NOT EXISTS ForumType
(
ForumTypeid uuid  PRIMARY KEY
,forumtype Varchar(128) NULL
,forumdescription text NULL

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


