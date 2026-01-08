
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_EnvironmentList"
              (
			  pvar_EnvironmentListid Varchar
			  )
              RETURNS TABLE(
                "EnvironmentListid" uuid
,environment Varchar
,environmentdescription Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:46:03*/
			  		 
              RETURN QUERY
			  SELECT  
				 EnvironmentList.EnvironmentListid
,EnvironmentList.environment
,EnvironmentList.environmentdescription

				 ,EnvironmentList.createduser,EnvironmentList.createddate,EnvironmentList.modifieduser,EnvironmentList.modifieddate
                 
                 
				 
			  FROM  EnvironmentList 

			  WHERE CAST(EnvironmentList.EnvironmentListid AS Varchar)=pvar_EnvironmentListid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

