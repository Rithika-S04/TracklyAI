CREATE TABLE IF NOT EXISTS Task
(
Taskid uuid  PRIMARY KEY
,tenantid uuid NULL
,viewertenantids Jsonb  NULL
,tasknumber Varchar(128) DEFAULT 'YYYYMMDD-99999' NOT NULL
,project uuid REFERENCES Project(Projectid) NULL
,projectdescription text NULL
,projectmodule uuid REFERENCES Modules(Modulesid) NULL
,moduledescription Varchar(256) NULL
,tasktype uuid REFERENCES TaskType(TaskTypeid) NULL
,taskname Varchar(128) NULL
,taskdescription text NULL
,attachment Varchar(4000) NULL
,owner uuid REFERENCES users(usersid) NULL
,startdate date NULL
,duedate date NULL
,priority Varchar(1080) NULL
,remindertype Varchar(1080) NULL
,reminderwhen Varchar(1080) NULL
,choosetime Varchar(10) NULL
,reminderdate Timestamp(3) NULL
,notifyuser Varchar(1080) DEFAULT '' NULL
,checklistcount int NULL
,taskstatus Varchar(1080) NULL
,linkedtask Varchar(1080) DEFAULT '' NULL
,dependenttask Varchar(1080) DEFAULT '' NULL
,dependencytype Varchar(1080) NULL
,UNIQUE(tenantid,tasknumber)

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


