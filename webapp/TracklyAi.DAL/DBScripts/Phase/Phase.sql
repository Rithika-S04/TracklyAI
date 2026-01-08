CREATE TABLE IF NOT EXISTS Phase
(
Phaseid uuid  PRIMARY KEY
,tenantid uuid NULL
,viewertenantids Jsonb  NULL
,project uuid REFERENCES Project(Projectid) NULL
,phasename Varchar(128) NOT NULL
,phasedescription text NULL
,phasestartdate date NOT NULL
,phaseenddate date NOT NULL
,phaseowner uuid REFERENCES users(usersid) NULL
,priority Varchar(1080) NOT NULL
,status Varchar(1080) NULL
,UNIQUE(tenantid,phasename)

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


