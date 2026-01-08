CREATE TABLE IF NOT EXISTS Meeting
(
Meetingid uuid  PRIMARY KEY
,tenantid uuid NULL
,viewertenantids Jsonb  NULL
,meetingno Varchar(128) DEFAULT 'YYYYMMDD-99999' NOT NULL
,meetingtitle Varchar(128) NULL
,meetingdescription text NULL
,meetingtype uuid REFERENCES MeetingType(MeetingTypeid) NULL
,project uuid REFERENCES Project(Projectid) NULL
,client uuid REFERENCES ClientInfo(ClientInfoid) NULL
,milestone uuid REFERENCES Milestone(Milestoneid) NULL
,scheduledstart Timestamp(3) NULL
,scheduledend Timestamp(3) NULL
,actualstart Timestamp(3) NULL
,actualend Timestamp(3) NULL
,durationminutes Varchar(10) NULL
,locationtype Varchar(1080) NULL
,physicallocation Varchar(128) NULL
,virtualplatform uuid REFERENCES MeetingPlatform(MeetingPlatformid) NULL
,meetingurl Varchar(256) NULL
,UNIQUE(tenantid,meetingno)

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


