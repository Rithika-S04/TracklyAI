CREATE TABLE IF NOT EXISTS Milestone
(
Milestoneid uuid  PRIMARY KEY
,tenantid uuid NULL
,viewertenantids Jsonb  NULL
,project uuid REFERENCES Project(Projectid) NULL
,milestoneno Varchar(128) DEFAULT 'YYYYMMDD-99999' NOT NULL
,milestonename Varchar(128) NOT NULL
,milestonedescription text NULL
,milestonestartdate date NOT NULL
,milestoneduedate date NOT NULL
,assignedto Varchar(1080) DEFAULT '' NULL
,priority Varchar(1080) NULL
,milestonestatus Varchar(1080) NOT NULL
,milestoneattachment Varchar(4000) NULL
,UNIQUE(tenantid,milestoneno,milestonename)

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


