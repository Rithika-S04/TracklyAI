CREATE TABLE IF NOT EXISTS UOM
(
UOMid uuid  PRIMARY KEY
,uomname Varchar(128) NULL
,uomcode Varchar(128) NULL

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


