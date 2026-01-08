CREATE TABLE IF NOT EXISTS Bug_applicationdetails
(
Bug_applicationdetailsid uuid PRIMARY KEY
,Bugid uuid REFERENCES Bug(Bugid)
,record_order int
,url Varchar(256) NULL
,applicationusername Varchar(128) NULL
,password Varchar(128) NULL
,action_date Timestamp(3) NOT NULL DEFAULT NOW()
,action_by uuid
,action character varying(50)
,isdeleted boolean NOT NULL DEFAULT FALSE
);


