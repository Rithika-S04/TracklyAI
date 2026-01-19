CREATE TABLE IF NOT EXISTS ProjectTeam
(
ProjectTeamid uuid  PRIMARY KEY
,tenantid uuid NULL
,viewertenantids Jsonb  NULL
,project uuid REFERENCES Project(Projectid) NULL
,teamname Varchar(128) NULL
,teammembername uuid REFERENCES users(usersid) NULL
,teammemberstatus Varchar(1080) NULL

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


