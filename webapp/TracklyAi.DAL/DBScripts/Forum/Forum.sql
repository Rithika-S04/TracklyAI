CREATE TABLE IF NOT EXISTS Forum
(
Forumid uuid  PRIMARY KEY
,tenantid uuid NULL
,viewertenantids Jsonb  NULL
,name Varchar(128) NOT NULL
,description text NULL
,type uuid REFERENCES ForumType(ForumTypeid) NULL
,orderindex int NULL
,threadcount int NULL
,messagecount int NULL
,UNIQUE(tenantid,name)

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


