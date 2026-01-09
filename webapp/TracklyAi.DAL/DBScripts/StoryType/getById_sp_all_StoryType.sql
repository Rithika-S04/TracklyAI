
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_StoryType"
              (
			  pvar_StoryTypeid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"StoryTypeid" uuid
,storytype Varchar
,storydescription Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/09/2026 07:09:33*/
			  		 
              RETURN QUERY
			  SELECT  
				 StoryType.tenantid
,tenant.businessname as _tenantname
,StoryType.StoryTypeid
,StoryType.storytype
,StoryType.storydescription

				 ,StoryType.createduser,StoryType.createddate,StoryType.modifieduser,StoryType.modifieddate
                 
                 
				 
			  FROM  StoryType 
 LEFT OUTER JOIN tenant ON StoryType.tenantid=tenant.tenantid

			  WHERE CAST(StoryType.StoryTypeid AS Varchar)=pvar_StoryTypeid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

