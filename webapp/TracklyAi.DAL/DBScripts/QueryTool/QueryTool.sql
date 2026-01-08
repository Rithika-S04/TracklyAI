CREATE TABLE IF NOT EXISTS QueryTool
(
QueryToolid uuid  PRIMARY KEY
,tenantid uuid NULL
,viewertenantids Jsonb  NULL
,project uuid REFERENCES Project(Projectid) NULL
,projectdescription text NULL
,projectowner uuid REFERENCES users(usersid) NULL
,task uuid REFERENCES Task(Taskid) NULL
,taskdescription text NULL
,db uuid REFERENCES DatabaseDetails(DatabaseDetailsid) NULL
,databaseip Varchar(128) NULL
,password Varchar(128) NULL
,status Varchar(1080) NULL
,databasetype Varchar(1080) NULL
,isactive Boolean NULL
,portnumber int NULL
,connectionstring Varchar(256) NULL

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


