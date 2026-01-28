
								CREATE OR REPLACE FUNCTION  "lookup_Project_projectowner"
								(
                                pvar_tenantid Varchar=null

                                
                                )
								RETURNS TABLE("ProjectTeamid" Varchar
,teamname Varchar
,project Varchar
,teamname Varchar
,teammembername Varchar
,teammemberstatus Varchar
) 
						 		AS $BODY$
                                declare lvar_tenantid varchar[];declare lstr_usersid varchar;
								BEGIN
								/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:58:04*/
							    
                SELECT  SPLIT_PART(pvar_tenantid, '|', 1),SPLIT_PART(pvar_tenantid, '|', 2) into lstr_usersid,pvar_tenantid;
		        
                if(pvar_tenantid is null or pvar_tenantid='' or pvar_tenantid='00000000-0000-0000-0000-000000000000')	
				then
                    SELECT STRING_TO_ARRAY(viewertenantids, ',') into lvar_tenantid
				    FROM users where users.usersid::varchar=lstr_usersid;	
                    if(lvar_tenantid is NULL)
					then 
						SELECT array_agg(tenant.tenantid) INTO lvar_tenantid FROM tenant;
               
					end if;
                else 
				  lvar_tenantid=ARRAY[pvar_tenantid];
                end if;
                lvar_tenantid := lvar_tenantid || ARRAY[''::character varying] || ARRAY['00000000-0000-0000-0000-000000000000'::character varying];



                                
                                RETURN QUERY        
								SELECT  
								CAST(ProjectTeam.ProjectTeamid AS Varchar) as ProjectTeamid,CAST(ProjectTeam.teamname AS Varchar) as teamname,CAST(ProjectTeam.project AS Varchar) as project,CAST(ProjectTeam.teamname AS Varchar) as teamname,CAST(ProjectTeam.teammembername AS Varchar) as teammembername,CAST(ProjectTeam.teammemberstatus AS Varchar) as teammemberstatus
								FROM ProjectTeam
								 WHERE COALESCE(cast(ProjectTeam.tenantid as varchar),'') = Any(lvar_tenantid) AND ProjectTeam.isdeleted=false

 ORDER BY ProjectTeam.project ASC
                                ;
								
											
								END
                                $BODY$
                                LANGUAGE plpgsql;

