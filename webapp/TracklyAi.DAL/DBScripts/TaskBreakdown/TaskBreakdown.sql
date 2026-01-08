CREATE TABLE IF NOT EXISTS TaskBreakdown
(
TaskBreakdownid uuid  PRIMARY KEY
,tenantid uuid NULL
,viewertenantids Jsonb  NULL
,verifiedby uuid  NULL
,verifieddate Timestamp(3)  NULL
,reviewcomments Varchar(4000)  NULL
,breakdownno Varchar(128) DEFAULT 'YYYYMMDD-99999' NOT NULL
,taskdetails uuid REFERENCES Task(Taskid) NULL
,description text NULL
,attachment Varchar(4000) NULL
,owner uuid REFERENCES users(usersid) NULL
,status Varchar(1080) NOT NULL
,totalestimatedhour Varchar(256) NULL
,verifiedstatus Varchar(1080) NULL
,UNIQUE(tenantid,breakdownno)
,TaskBreakdown_breakdownandestimation Jsonb

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


