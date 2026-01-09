 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_StoryStatus"
			  (
				  pvar_StoryStatusid Varchar
			  )
			  RETURNS TABLE(
                storystatus Varchar
,storydescription Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,StoryStatusid uuid
                
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/09/2026 07:10:29*/
               
              RETURN QUERY
			  SELECT 
				 StoryStatus.storystatus
,StoryStatus.storydescription

				 ,StoryStatus.createduser,StoryStatus.createddate,StoryStatus.modifieduser,StoryStatus.modifieddate
				 ,StoryStatus.tenantid
                 ,StoryStatus.StoryStatusid
                    
			  FROM StoryStatus
			  WHERE CAST(StoryStatus.StoryStatusid AS Varchar)=pvar_StoryStatusid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

