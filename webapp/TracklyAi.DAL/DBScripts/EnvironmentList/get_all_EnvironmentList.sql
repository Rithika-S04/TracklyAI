 
			  
			  CREATE OR REPLACE FUNCTION  "get_all_EnvironmentList"
              (
			  pvar_tenantid Varchar=null
              )
			  RETURNS TABLE(
                environment Varchar
,environmentdescription Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                ,"EnvironmentListid" uuid
               )
               AS $BODY$
               BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:46:03*/

			 
                RETURN QUERY
                SELECT 
                EnvironmentList.environment
,EnvironmentList.environmentdescription

                ,EnvironmentList.createduser,EnvironmentList.createddate,EnvironmentList.modifieduser,EnvironmentList.modifieddate
                ,EnvironmentList.EnvironmentListid
                FROM EnvironmentList
			    
                 WHERE EnvironmentList.isdeleted=false
                ;
			 

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

