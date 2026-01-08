CREATE TABLE IF NOT EXISTS Requirement
(
Requirementid uuid  PRIMARY KEY
,tenantid uuid NULL
,viewertenantids Jsonb  NULL
,project uuid REFERENCES Project(Projectid) NOT NULL
,parent Varchar(1080) DEFAULT '' NULL
,requirementtype uuid REFERENCES RequirementType(RequirementTypeid) NULL
,requirementno Varchar(128) DEFAULT 'YYYYMMDD-99999' NOT NULL
,requirementtitle Varchar(128) NOT NULL
,requirementdescription text NOT NULL
,detailedspecification text NULL
,sourcetype uuid REFERENCES RequirementSourceType(RequirementSourceTypeid) NULL
,sourcedetail Varchar(128) NOT NULL
,submittedby uuid REFERENCES users(usersid) NOT NULL
,submitteddate Timestamp(3) NOT NULL
,prioritylevel Varchar(1080) NOT NULL
,businessvalue int NOT NULL
,businessimpact Varchar(1080) NOT NULL
,status Varchar(1080) NOT NULL
,scopein Varchar(1080) NOT NULL
,complexity Varchar(1080) NOT NULL
,estimatedefforthour int NULL
,stakeholder Varchar(1080) DEFAULT '' NULL
,primarystakeholder uuid REFERENCES users(usersid) NULL
,businessowner uuid REFERENCES users(usersid) NULL
,technicalowner uuid REFERENCES users(usersid) NULL
,rishlevel Varchar(1080) NULL
,riskdescription Varchar(128) NULL
,constraintsin Varchar(128) NULL
,assumptions Varchar(128) NULL
,attachment Varchar(4000) NULL
,UNIQUE(tenantid,requirementno)

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


