 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_QueryTool"
			  (
				  pvar_QueryToolid Varchar
			  )
			  RETURNS TABLE(
                project uuid
,projectdescription text
,projectowner uuid
,task uuid
,taskdescription text
,db uuid
,databaseip Varchar
,password Varchar
,status Varchar
,databasetype Varchar
,isactive Boolean
,portnumber int
,connectionstring Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,QueryToolid uuid
                
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:59:05*/
               
              RETURN QUERY
			  SELECT 
				 QueryTool.project
,QueryTool.projectdescription
,QueryTool.projectowner
,QueryTool.task
,QueryTool.taskdescription
,QueryTool.db
,QueryTool.databaseip
,QueryTool.password
,QueryTool.status
,QueryTool.databasetype
,COALESCE(QueryTool.isactive,true) as isactive
,QueryTool.portnumber
,QueryTool.connectionstring

				 ,QueryTool.createduser,QueryTool.createddate,QueryTool.modifieduser,QueryTool.modifieddate
				 ,QueryTool.tenantid
                 ,QueryTool.QueryToolid
                    
			  FROM QueryTool
			  WHERE CAST(QueryTool.QueryToolid AS Varchar)=pvar_QueryToolid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

