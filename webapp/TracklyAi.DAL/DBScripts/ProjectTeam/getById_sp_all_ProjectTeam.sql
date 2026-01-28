
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_ProjectTeam"
              (
			  pvar_ProjectTeamid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"ProjectTeamid" uuid
,project Varchar
,teamname Varchar
,teammembername Varchar
,teammemberstatus Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:01:37*/
			  		 
              RETURN QUERY
			  SELECT  
				 ProjectTeam.tenantid
,tenant.businessname as _tenantname
,ProjectTeam.ProjectTeamid
,CAST(_Project.projectname||' '||_Project.projectno AS VARCHAR) as project
,ProjectTeam.teamname
,CAST(__users.username||' '||__users.userrole AS VARCHAR) as teammembername
,ProjectTeam.teammemberstatus

				 ,ProjectTeam.createduser,ProjectTeam.createddate,ProjectTeam.modifieduser,ProjectTeam.modifieddate
                 
                 
				 
			  FROM  ProjectTeam 
 LEFT OUTER JOIN tenant ON ProjectTeam.tenantid=tenant.tenantid
LEFT OUTER JOIN Project _Project ON ProjectTeam.project=_Project.Projectid
LEFT OUTER JOIN users __users ON ProjectTeam.teammembername=__users.usersid

			  WHERE CAST(ProjectTeam.ProjectTeamid AS Varchar)=pvar_ProjectTeamid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

