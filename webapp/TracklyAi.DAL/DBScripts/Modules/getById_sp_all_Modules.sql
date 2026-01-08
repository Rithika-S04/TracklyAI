
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_Modules"
              (
			  pvar_Modulesid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"Modulesid" uuid
,project Varchar
,modulename Varchar
,moduledescription Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:45:26*/
			  		 
              RETURN QUERY
			  SELECT  
				 Modules.tenantid
,tenant.businessname as _tenantname
,Modules.Modulesid
,CAST(_Project.projectname AS VARCHAR) as project
,Modules.modulename
,Modules.moduledescription

				 ,Modules.createduser,Modules.createddate,Modules.modifieduser,Modules.modifieddate
                 
                 
				 
			  FROM  Modules 
 LEFT OUTER JOIN tenant ON Modules.tenantid=tenant.tenantid
LEFT OUTER JOIN Project _Project ON Modules.project=_Project.Projectid

			  WHERE CAST(Modules.Modulesid AS Varchar)=pvar_Modulesid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

