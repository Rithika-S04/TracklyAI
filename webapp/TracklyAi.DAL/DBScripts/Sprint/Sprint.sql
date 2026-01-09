CREATE TABLE IF NOT EXISTS Sprint
(
Sprintid uuid  PRIMARY KEY
,tenantid uuid NULL
,viewertenantids Jsonb  NULL
,project uuid REFERENCES Project(Projectid) NULL
,sprintno Varchar(128) DEFAULT 'YYYYMMDD-99999' NOT NULL
,sprintname Varchar(128) NOT NULL
,sprintstartdate date NOT NULL
,sprintenddate date NOT NULL
,sprintgoal text NOT NULL
,sprintvelocity int NULL
,sprintstatus Varchar(1080) NULL
,teammember Varchar(1080) DEFAULT '' NULL
,retrospectivenote text NULL
,sprintreviewdate date NULL
,epic Varchar(1080) DEFAULT '' NULL
,story Varchar(1080) DEFAULT '' NULL
,task Varchar(1080) DEFAULT '' NULL
,UNIQUE(tenantid,sprintno,sprintname)

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


