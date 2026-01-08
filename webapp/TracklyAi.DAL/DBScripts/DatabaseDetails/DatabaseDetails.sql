CREATE TABLE IF NOT EXISTS DatabaseDetails
(
DatabaseDetailsid uuid  PRIMARY KEY
,tenantid uuid NULL
,viewertenantids Jsonb  NULL
,project uuid REFERENCES Project(Projectid) NOT NULL
,projectdescription text NULL
,status Varchar(1080) NULL
,environment Varchar(1080) NOT NULL
,databasetype Varchar(1080) NULL
,isactive Boolean NULL
,databaseip Varchar(128) NULL
,password Varchar(128) NULL
,portnumber int NULL
,connectionstring Varchar(256) NULL
,verifiedstatus Varchar(1080) NULL
,UNIQUE(tenantid,project,environment)

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


