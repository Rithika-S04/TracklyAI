
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_ForumType"
              (
			  pvar_ForumTypeid Varchar
			  )
              RETURNS TABLE(
                "ForumTypeid" uuid
,forumtype Varchar
,forumdescription text
,createduser uuid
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

			  WHERE CAST(ForumType.ForumTypeid AS Varchar)=pvar_ForumTypeid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

