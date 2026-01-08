 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_Forum"
			  (
				  pvar_Forumid Varchar
			  )
			  RETURNS TABLE(
                name Varchar
,description text
,type uuid
,orderindex int
,threadcount int
,messagecount int
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,Forumid uuid
                
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:47:58*/
               
              RETURN QUERY
			  SELECT 
				 Forum.name
,Forum.description
,Forum.type
,Forum.orderindex
,Forum.threadcount
,Forum.messagecount

				 ,Forum.createduser,Forum.createddate,Forum.modifieduser,Forum.modifieddate
				 ,Forum.tenantid
                 ,Forum.Forumid
                    
			  FROM Forum
			  WHERE CAST(Forum.Forumid AS Varchar)=pvar_Forumid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

