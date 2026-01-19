
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_Project"
              (
			  pvar_Projectid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"Projectid" uuid
,projectno Varchar
,projectname Varchar
,projectdescription text
,projectowner Varchar
,teamname Varchar
,teammembername Varchar
,teammemberstatus Varchar
,projecttype Varchar
,projectcategory Varchar
,startdate Varchar
,estimatedenddate Varchar
,actualenddate Varchar
,deadline Varchar
,healthstatus Varchar
,projectstatus Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/15/2026 23:23:11*/
			  		 
              RETURN QUERY
			  SELECT  
				 Project.tenantid
,tenant.businessname as _tenantname
,Project.Projectid
,Project.projectno
,Project.projectname
,Project.projectdescription
,CAST(_ProjectTeam.teamname||' '||_ProjectTeam.project AS VARCHAR) as projectowner
,Project.teamname
,CAST(__users.username||' '||__users.userrole AS VARCHAR) as teammembername
,Project.teammemberstatus
,CAST(___ProjectType.projecttype AS VARCHAR) as projecttype
,CAST(____ProjectCategory.projectcategory AS VARCHAR) as projectcategory
,CAST(COALESCE(to_char(Project.startdate,'dd/MM/yyyy'),'') AS Varchar) as startdate
,CAST(COALESCE(to_char(Project.estimatedenddate,'dd/MM/yyyy'),'') AS Varchar) as estimatedenddate
,CAST(COALESCE(to_char(Project.actualenddate,'dd/MM/yyyy'),'') AS Varchar) as actualenddate
,CAST(COALESCE(to_char(Project.deadline,'dd/MM/yyyy'),'') AS Varchar) as deadline
,Project.healthstatus
,Project.projectstatus

				 ,Project.createduser,Project.createddate,Project.modifieduser,Project.modifieddate
                 
                 
				 
			  FROM  Project 
 LEFT OUTER JOIN tenant ON Project.tenantid=tenant.tenantid
LEFT OUTER JOIN ProjectTeam _ProjectTeam ON Project.projectowner=_ProjectTeam.ProjectTeamid
LEFT OUTER JOIN users __users ON Project.teammembername=__users.usersid
LEFT OUTER JOIN ProjectType ___ProjectType ON Project.projecttype=___ProjectType.ProjectTypeid
LEFT OUTER JOIN ProjectCategory ____ProjectCategory ON Project.projectcategory=____ProjectCategory.ProjectCategoryid

			  WHERE CAST(Project.Projectid AS Varchar)=pvar_Projectid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

