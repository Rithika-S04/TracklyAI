
			  CREATE OR REPLACE FUNCTION  "Forum_Type_List"
              ()
			  RETURNS TABLE(ForumTypeid uuid
,forumtype Varchar,forumdescription text,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
)
			  AS $BODY$
              
              
			  BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:00:45*/
			  		
              
                RETURN QUERY
				SELECT  
				ForumType.ForumTypeid
,ForumType.forumtype
,ForumType.forumdescription

				
				,ForumType.createduser,ForumType.createddate,ForumType.modifieduser,ForumType.modifieddate
				FROM  ForumType 

				WHERE ForumType.isdeleted=false 

				 ORDER BY ForumType.createddate DESC;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

