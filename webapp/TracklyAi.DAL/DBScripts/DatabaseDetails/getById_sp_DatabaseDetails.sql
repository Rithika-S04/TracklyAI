 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_DatabaseDetails"
			  (
				  pvar_DatabaseDetailsid Varchar
			  )
			  RETURNS TABLE(
                project uuid
,projectdescription text
,status Varchar
,environment Varchar
,databasetype Varchar
,isactive Boolean
,databaseip Varchar
,password Varchar
,portnumber int
,connectionstring Varchar
,verifiedstatus Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,DatabaseDetailsid uuid
                
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:59:13*/
               
              RETURN QUERY
			  SELECT 
				 DatabaseDetails.project
,DatabaseDetails.projectdescription
,DatabaseDetails.status
,DatabaseDetails.environment
,DatabaseDetails.databasetype
,COALESCE(DatabaseDetails.isactive,true) as isactive
,DatabaseDetails.databaseip
,DatabaseDetails.password
,DatabaseDetails.portnumber
,DatabaseDetails.connectionstring
,DatabaseDetails.verifiedstatus

				 ,DatabaseDetails.createduser,DatabaseDetails.createddate,DatabaseDetails.modifieduser,DatabaseDetails.modifieddate
				 ,DatabaseDetails.tenantid
                 ,DatabaseDetails.DatabaseDetailsid
                    
			  FROM DatabaseDetails
			  WHERE CAST(DatabaseDetails.DatabaseDetailsid AS Varchar)=pvar_DatabaseDetailsid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

