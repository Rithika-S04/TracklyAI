CREATE TABLE IF NOT EXISTS Bug
(
Bugid uuid  PRIMARY KEY
,tenantid uuid NULL
,viewertenantids Jsonb  NULL
,issueno Varchar(128) DEFAULT 'YYYYMMDD-99999' NOT NULL
,project uuid REFERENCES Project(Projectid) NULL
,modules uuid REFERENCES Modules(Modulesid) NULL
,modulename Varchar(128) NULL
,issuetitle Varchar(128) NULL
,issuedescription text NULL
,issuescreenshort Varchar(4000) NULL
,issuetype Varchar(1080) NULL
,reportedby uuid REFERENCES users(usersid) NULL
,reporteddate date NULL
,istriagged Boolean NULL
,reviewstatus Varchar(1080) NULL
,revieweddate date NULL
,testerstatus Varchar(1080) NULL
,testercomment Varchar(256) NULL
,results Varchar(4000) NULL
,testingcloseddate date NULL
,UNIQUE(tenantid,issueno)

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


