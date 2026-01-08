CREATE TABLE IF NOT EXISTS Requirement_referenceslink
(
Requirement_referenceslinkid uuid PRIMARY KEY
,Requirementid uuid REFERENCES Requirement(Requirementid)
,record_order int
,referencename Varchar(128) NULL
,url Varchar(256) NULL
,action_date Timestamp(3) NOT NULL DEFAULT NOW()
,action_by uuid
,action character varying(50)
,isdeleted boolean NOT NULL DEFAULT FALSE
);


