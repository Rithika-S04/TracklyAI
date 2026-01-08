CREATE TABLE IF NOT EXISTS Epic
(
Epicid uuid  PRIMARY KEY
,tenantid uuid NULL
,viewertenantids Jsonb  NULL
,project uuid REFERENCES Project(Projectid) NULL
,phase uuid REFERENCES Phase(Phaseid) NULL
,milestone uuid REFERENCES Milestone(Milestoneid) NULL
,requirement uuid REFERENCES Requirement(Requirementid) NULL
,requirementdescription text NULL
,linkedrequirement Varchar(1080) DEFAULT '' NULL
,epicname Varchar(128) NOT NULL
,epicdescription text NULL
,epicpriority Varchar(1080) NOT NULL
,epicstatus Varchar(1080) NOT NULL
,epicowner uuid REFERENCES users(usersid) NULL
,epicstartdate date NULL
,epicduedate date NULL
,UNIQUE(tenantid,epicname)

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


