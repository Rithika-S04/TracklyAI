
								CREATE OR REPLACE FUNCTION  "lookup_change_Project_projectowner"(
								pvar_ProjectTeamid Varchar(50)=null
                                )
								RETURNS TABLE("ProjectTeamid" Varchar
,teamname Varchar
,project Varchar
,teamname Varchar
,teammembername Varchar
,teammemberstatus Varchar
) 
						 		AS $BODY$
								BEGIN
								/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/15/2026 23:23:10*/
										
                                RETURN QUERY
								SELECT  
									CAST(ProjectTeam.ProjectTeamid AS Varchar) as ProjectTeamid
,CAST(ProjectTeam.teamname AS Varchar) as teamname
,CAST(ProjectTeam.project AS Varchar) as project
,CAST(ProjectTeam.teamname AS Varchar) as teamname
,CAST(ProjectTeam.teammembername AS Varchar) as teammembername
,CAST(ProjectTeam.teammemberstatus AS Varchar) as teammemberstatus

								FROM ProjectTeam
							   WHERE (CAST(ProjectTeam.ProjectTeamid AS VARCHAR) = pvar_ProjectTeamid)
;
								
											
								END
                                $BODY$
                                LANGUAGE plpgsql;

