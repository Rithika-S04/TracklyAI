 
			  
			  CREATE OR REPLACE FUNCTION  "get_all_ForumType"
              (
			  pvar_tenantid Varchar=null
              )
			  RETURNS TABLE(
                forumtype Varchar
,forumdescription text
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                ,"ForumTypeid" uuid
               )
               AS $BODY$
               BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:00:45*/

			 
                RETURN QUERY
                SELECT 
                ForumType.forumtype
,ForumType.forumdescription

                ,ForumType.createduser,ForumType.createddate,ForumType.modifieduser,ForumType.modifieddate
                ,ForumType.ForumTypeid
                FROM ForumType
			    
                 WHERE ForumType.isdeleted=false
                ;
			 

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

