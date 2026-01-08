
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_DatabaseDetails"
              (
			  pvar_DatabaseDetailsid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"DatabaseDetailsid" uuid
,project Varchar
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

                
                
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:46:29*/
			  		 
              RETURN QUERY
			  SELECT  
				 DatabaseDetails.tenantid
,tenant.businessname as _tenantname
,DatabaseDetails.DatabaseDetailsid
,CAST(_Project.projectname AS VARCHAR) as project
,DatabaseDetails.projectdescription
,DatabaseDetails.status
,DatabaseDetails.environment
,DatabaseDetails.databasetype
,DatabaseDetails.isactive
,DatabaseDetails.databaseip
,DatabaseDetails.password
,DatabaseDetails.portnumber
,DatabaseDetails.connectionstring
,DatabaseDetails.verifiedstatus

				 ,DatabaseDetails.createduser,DatabaseDetails.createddate,DatabaseDetails.modifieduser,DatabaseDetails.modifieddate
                 
                 
				 
			  FROM  DatabaseDetails 
 LEFT OUTER JOIN tenant ON DatabaseDetails.tenantid=tenant.tenantid
INNER JOIN Project _Project ON DatabaseDetails.project=_Project.Projectid

			  WHERE CAST(DatabaseDetails.DatabaseDetailsid AS Varchar)=pvar_DatabaseDetailsid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

