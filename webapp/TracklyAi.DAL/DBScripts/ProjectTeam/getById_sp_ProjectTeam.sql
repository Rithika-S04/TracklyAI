 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_ProjectTeam"
			  (
				  pvar_ProjectTeamid Varchar
			  )
			  RETURNS TABLE(
                project uuid
,teamname Varchar
,teammembername uuid
,teammemberstatus Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,ProjectTeamid uuid
                
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:01:37*/
               
              RETURN QUERY
			  SELECT 
				 ProjectTeam.project
,ProjectTeam.teamname
,ProjectTeam.teammembername
,ProjectTeam.teammemberstatus

				 ,ProjectTeam.createduser,ProjectTeam.createddate,ProjectTeam.modifieduser,ProjectTeam.modifieddate
				 ,ProjectTeam.tenantid
                 ,ProjectTeam.ProjectTeamid
                    
			  FROM ProjectTeam
			  WHERE CAST(ProjectTeam.ProjectTeamid AS Varchar)=pvar_ProjectTeamid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

