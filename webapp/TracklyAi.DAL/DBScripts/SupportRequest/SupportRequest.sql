CREATE TABLE IF NOT EXISTS SupportRequest
(
SupportRequestid uuid  PRIMARY KEY
,tenantid uuid NULL
,viewertenantids Jsonb  NULL
,project uuid REFERENCES Project(Projectid) NULL
,projectdescription text NULL
,status Varchar(1080) NULL
,projectmodule uuid REFERENCES Modules(Modulesid) NULL
,description Varchar(256) NULL
,supportno Varchar(128) DEFAULT 'YYYYMMDD-99999' NOT NULL
,supporttitle Varchar(128) NULL
,supportdescription text NULL
,attachement Varchar(4000) NULL
,severity Varchar(1080) NULL
,raiseddate date NULL
,UNIQUE(tenantid,supportno)

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


