CREATE TABLE IF NOT EXISTS Project
(
Projectid uuid  PRIMARY KEY
,tenantid uuid NULL
,viewertenantids Jsonb  NULL
,projectno Varchar(128) DEFAULT 'YYYYMMDD-99999' NOT NULL
,projectname Varchar(128) NULL
,projectdescription text NULL
,projectowner uuid REFERENCES ProjectTeam(ProjectTeamid) NULL
,teamname Varchar(128) NULL
,teammembername uuid REFERENCES users(usersid) NULL
,teammemberstatus Varchar(1080) NULL
,projecttype uuid REFERENCES ProjectType(ProjectTypeid) NULL
,projectcategory uuid REFERENCES ProjectCategory(ProjectCategoryid) NULL
,startdate date NULL
,estimatedenddate date NULL
,actualenddate date NULL
,deadline date NULL
,healthstatus Varchar(1080) NULL
,projectstatus Varchar(1080) NULL
,UNIQUE(tenantid,projectno)

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


