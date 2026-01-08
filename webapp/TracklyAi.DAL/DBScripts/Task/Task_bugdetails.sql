CREATE TABLE IF NOT EXISTS Task_bugdetails
(
Task_bugdetailsid uuid PRIMARY KEY
,Taskid uuid REFERENCES Task(Taskid)
,record_order int
,bug uuid REFERENCES Bug(Bugid) NULL
,issuetitle Varchar(128) NULL
,modules uuid REFERENCES Modules(Modulesid) NULL
,issuedescription text NULL
,issuescreenshort Varchar(4000) NULL
,issuetype Varchar(1080) NULL
,reportedby uuid REFERENCES users(usersid) NULL
,istriagged Boolean NULL
,reviewstatus Varchar(1080) NULL
,action_date Timestamp(3) NOT NULL DEFAULT NOW()
,action_by uuid
,action character varying(50)
,isdeleted boolean NOT NULL DEFAULT FALSE
);
CREATE TABLE IF NOT EXISTS Task_supportdetails
(
Task_supportdetailsid uuid PRIMARY KEY
,Taskid uuid REFERENCES Task(Taskid)
,record_order int
,support uuid REFERENCES SupportRequest(SupportRequestid) NULL
,supporttitle Varchar(128) NULL
,project uuid REFERENCES Project(Projectid) NULL
,supportdescription text NULL
,attachement Varchar(4000) NULL
,severity Varchar(1080) NULL
,raiseddate date NULL
,action_date Timestamp(3) NOT NULL DEFAULT NOW()
,action_by uuid
,action character varying(50)
,isdeleted boolean NOT NULL DEFAULT FALSE
);
CREATE TABLE IF NOT EXISTS Task_checklist
(
Task_checklistid uuid PRIMARY KEY
,Taskid uuid REFERENCES Task(Taskid)
,record_order int
,checkliststatus Boolean NULL
,checklistitem Varchar(128) NULL
,assignedto uuid REFERENCES users(usersid) NULL
,action_date Timestamp(3) NOT NULL DEFAULT NOW()
,action_by uuid
,action character varying(50)
,isdeleted boolean NOT NULL DEFAULT FALSE
);


