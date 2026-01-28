 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_EnvironmentList"
			  (
				  pvar_EnvironmentListid Varchar
			  )
			  RETURNS TABLE(
                environment Varchar
,environmentdescription Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                ,EnvironmentListid uuid
                
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:58:46*/
               
              RETURN QUERY
			  SELECT 
				 EnvironmentList.environment
,EnvironmentList.environmentdescription

				 ,EnvironmentList.createduser,EnvironmentList.createddate,EnvironmentList.modifieduser,EnvironmentList.modifieddate
				 
                 ,EnvironmentList.EnvironmentListid
                    
			  FROM EnvironmentList
			  WHERE CAST(EnvironmentList.EnvironmentListid AS Varchar)=pvar_EnvironmentListid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

