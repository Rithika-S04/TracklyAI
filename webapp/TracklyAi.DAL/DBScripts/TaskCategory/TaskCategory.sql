CREATE TABLE IF NOT EXISTS TaskCategory
(
TaskCategoryid uuid  PRIMARY KEY
,taskcategoryname Varchar(128) NULL
,taskcategorydescription Varchar(256) NULL

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


