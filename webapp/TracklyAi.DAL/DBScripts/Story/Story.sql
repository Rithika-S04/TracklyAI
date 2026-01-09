CREATE TABLE IF NOT EXISTS Story
(
Storyid uuid  PRIMARY KEY
,tenantid uuid NULL
,viewertenantids Jsonb  NULL
,project uuid REFERENCES Project(Projectid) NOT NULL
,epic uuid REFERENCES Epic(Epicid) NOT NULL
,requirement uuid REFERENCES Requirement(Requirementid) NULL
,storyno uuid NULL
,storytitle Varchar(128) NULL
,storydescription text NULL
,userstorystatement text NOT NULL
,storystatus Varchar(1080) NULL
,storytype Varchar(1080) NULL
,priority int NULL
,storypoints int NULL
,estimatedhours int NULL
,duedate date NULL
,startdate date NULL

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


