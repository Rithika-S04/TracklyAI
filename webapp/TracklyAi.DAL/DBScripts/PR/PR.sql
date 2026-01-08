CREATE TABLE IF NOT EXISTS PR
(
PRid uuid  PRIMARY KEY
,tenantid uuid NULL
,viewertenantids Jsonb  NULL
,sourcebranch Varchar(128) NOT NULL
,targetbranch Varchar(128) NOT NULL
,title Varchar(128) NOT NULL
,description text NOT NULL
,assignee Varchar(128) NULL
,reviewer Varchar(128) NULL
,label Varchar(1080) DEFAULT '' NULL
,mergecanstart Varchar(1080) NULL
,scheduleddate Timestamp(3) NULL
,commits text NULL
,changes text NULL
,reviewcomment text NULL
,mergedby Varchar(128) NULL

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


