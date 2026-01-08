CREATE TABLE IF NOT EXISTS MeetingPlatform
(
MeetingPlatformid uuid  PRIMARY KEY
,platformname Varchar(128) NULL
,platformcode Varchar(128) NULL
,platformdescription text NULL

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


