CREATE TABLE IF NOT EXISTS ClientInfo
(
ClientInfoid uuid  PRIMARY KEY
,tenantid uuid NULL
,viewertenantids Jsonb  NULL
,clientid Varchar(128) DEFAULT 'YYYYMMDD-99999' NOT NULL
,clientname Varchar(128) NOT NULL
,email Varchar(128) NULL
,industry Varchar(1080) NOT NULL
,companysize Varchar(1080) NOT NULL
,billingtier Varchar(1080) NOT NULL
,contractstartdate date NOT NULL
,contractenddate date NULL
,paymentterm Varchar(256) NOT NULL
,status Varchar(1080) NOT NULL
,UNIQUE(tenantid,clientid,clientname)

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


