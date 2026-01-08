CREATE TABLE IF NOT EXISTS MeetingType
(
MeetingTypeid uuid  PRIMARY KEY
,meetingtype Varchar(128) NULL
,meetingtypedescription Varchar(128) NULL

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


