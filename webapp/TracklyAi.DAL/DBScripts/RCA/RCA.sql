CREATE TABLE IF NOT EXISTS RCA
(
RCAid uuid  PRIMARY KEY
,tenantid uuid NULL
,viewertenantids Jsonb  NULL
,rcano Varchar(128) DEFAULT 'YYYYMMDD-99999' NOT NULL
,task uuid REFERENCES Task(Taskid) NULL
,preparedby uuid REFERENCES users(usersid) NULL
,origintype Varchar(128) NULL
,phaseintroduced Varchar(128) NULL
,phasedetected Varchar(128) NULL
,defectdescription text NULL
,rootcausetype Varchar(128) NULL
,rootcausesummary text NULL
,whyanalysis text NULL
,contributingfactors text NULL
,correctiveaction text NULL
,preventiveaction text NULL
,reviewedby uuid REFERENCES users(usersid) NULL
,reviewercomments text NULL
,nextstep Varchar(128) NULL
,estimatedhrs int NULL
,UNIQUE(tenantid,rcano)

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


