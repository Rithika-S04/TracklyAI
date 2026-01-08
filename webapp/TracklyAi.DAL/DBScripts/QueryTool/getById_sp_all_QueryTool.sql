
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_QueryTool"
              (
			  pvar_QueryToolid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"QueryToolid" uuid
,project Varchar
,projectdescription text
,projectowner Varchar
,task Varchar
,taskdescription text
,db Varchar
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

                
                
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:46:22*/
			  		 
              RETURN QUERY
			  SELECT  
				 QueryTool.tenantid
,tenant.businessname as _tenantname
,QueryTool.QueryToolid
,CAST(_Project.projectname AS VARCHAR) as project
,QueryTool.projectdescription
,CAST(__users.username||' '||__users.userrole AS VARCHAR) as projectowner
,CAST(___Task.tasknumber AS VARCHAR) as task
,QueryTool.taskdescription
,CAST(____DatabaseDetails.environment AS VARCHAR) as db
,QueryTool.databaseip
,QueryTool.password
,QueryTool.status
,QueryTool.databasetype
,QueryTool.isactive
,QueryTool.portnumber
,QueryTool.connectionstring

				 ,QueryTool.createduser,QueryTool.createddate,QueryTool.modifieduser,QueryTool.modifieddate
                 
                 
				 
			  FROM  QueryTool 
 LEFT OUTER JOIN tenant ON QueryTool.tenantid=tenant.tenantid
LEFT OUTER JOIN Project _Project ON QueryTool.project=_Project.Projectid
LEFT OUTER JOIN users __users ON QueryTool.projectowner=__users.usersid
LEFT OUTER JOIN Task ___Task ON QueryTool.task=___Task.Taskid
LEFT OUTER JOIN DatabaseDetails ____DatabaseDetails ON QueryTool.db=____DatabaseDetails.DatabaseDetailsid

			  WHERE CAST(QueryTool.QueryToolid AS Varchar)=pvar_QueryToolid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

