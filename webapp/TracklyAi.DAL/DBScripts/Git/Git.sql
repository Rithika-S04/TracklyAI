CREATE TABLE IF NOT EXISTS Git
(
Gitid uuid  PRIMARY KEY
,tenantid uuid NULL
,viewertenantids Jsonb  NULL
,project uuid REFERENCES Project(Projectid) NULL
,projectdescription text NULL
,status Varchar(1080) NULL
,env uuid REFERENCES EnvironmentList(EnvironmentListid) NULL
,isactive Boolean NULL
,versioncontrolplatform Varchar(1080) NULL
,isselfhosted Boolean NULL
,gitlabip Varchar(128) NULL
,gitlabserverpassword Varchar(128) NULL
,gitlabserverportnumber Varchar(128) NULL
,giturl Varchar(256) NULL
,gitusername Varchar(128) NULL
,gitauthtoken Varchar(128) NULL
,defaultbranchname Varchar(128) NULL
,isprivate Boolean NULL
,webhookurl Varchar(128) NULL

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


