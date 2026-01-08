
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_SupportRequest"
              (
			  pvar_SupportRequestid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"SupportRequestid" uuid
,project Varchar
,projectdescription text
,status Varchar
,projectmodule Varchar
,description Varchar
,supportno Varchar
,supporttitle Varchar
,supportdescription text
,attachement Varchar
,severity Varchar
,raiseddate Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:45:54*/
			  		 
              RETURN QUERY
			  SELECT  
				 SupportRequest.tenantid
,tenant.businessname as _tenantname
,SupportRequest.SupportRequestid
,CAST(_Project.projectname AS VARCHAR) as project
,SupportRequest.projectdescription
,SupportRequest.status
,CAST(__Modules.modulename AS VARCHAR) as projectmodule
,SupportRequest.description
,SupportRequest.supportno
,SupportRequest.supporttitle
,SupportRequest.supportdescription
,SupportRequest.attachement
,SupportRequest.severity
,CAST(COALESCE(to_char(SupportRequest.raiseddate,'dd/MM/yyyy'),'') AS Varchar) as raiseddate

				 ,SupportRequest.createduser,SupportRequest.createddate,SupportRequest.modifieduser,SupportRequest.modifieddate
                 
                 
				 
			  FROM  SupportRequest 
 LEFT OUTER JOIN tenant ON SupportRequest.tenantid=tenant.tenantid
LEFT OUTER JOIN Project _Project ON SupportRequest.project=_Project.Projectid
LEFT OUTER JOIN Modules __Modules ON SupportRequest.projectmodule=__Modules.Modulesid

			  WHERE CAST(SupportRequest.SupportRequestid AS Varchar)=pvar_SupportRequestid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

