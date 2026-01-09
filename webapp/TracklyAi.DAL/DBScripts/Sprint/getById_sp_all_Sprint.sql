
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_Sprint"
              (
			  pvar_Sprintid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"Sprintid" uuid
,project Varchar
,sprintno Varchar
,sprintname Varchar
,sprintstartdate Varchar
,sprintenddate Varchar
,sprintgoal text
,sprintvelocity int
,sprintstatus Varchar
,teammember Varchar
,retrospectivenote text
,sprintreviewdate Varchar
,epic Varchar
,story Varchar
,task Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/09/2026 08:53:47*/
			  		 
              RETURN QUERY
			  SELECT  
				 Sprint.tenantid
,tenant.businessname as _tenantname
,Sprint.Sprintid
,CAST(_Project.projectname||' '||_Project.projectno AS VARCHAR) as project
,Sprint.sprintno
,Sprint.sprintname
,CAST(COALESCE(to_char(Sprint.sprintstartdate,'dd/MM/yyyy'),'') AS Varchar) as sprintstartdate
,CAST(COALESCE(to_char(Sprint.sprintenddate,'dd/MM/yyyy'),'') AS Varchar) as sprintenddate
,Sprint.sprintgoal
,Sprint.sprintvelocity
,Sprint.sprintstatus
,Sprint.teammember
,Sprint.retrospectivenote
,CAST(COALESCE(to_char(Sprint.sprintreviewdate,'dd/MM/yyyy'),'') AS Varchar) as sprintreviewdate
,Sprint.epic
,Sprint.story
,Sprint.task

				 ,Sprint.createduser,Sprint.createddate,Sprint.modifieduser,Sprint.modifieddate
                 
                 
				 
			  FROM  Sprint 
 LEFT OUTER JOIN tenant ON Sprint.tenantid=tenant.tenantid
LEFT OUTER JOIN Project _Project ON Sprint.project=_Project.Projectid

			  WHERE CAST(Sprint.Sprintid AS Varchar)=pvar_Sprintid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

