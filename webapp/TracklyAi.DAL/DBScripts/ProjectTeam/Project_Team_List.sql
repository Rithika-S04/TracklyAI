
			  CREATE OR REPLACE FUNCTION  "Project_Team_List"
              (pvar_tenantid Varchar
)
			  RETURNS TABLE(tenantid uuid
,_tenantName Varchar(128)
,ProjectTeamid uuid
,project uuid,project_master Varchar,teammembername uuid,teammembername_master Varchar,teammemberstatus Varchar,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
)
			  AS $BODY$
              declare lvar_tenantid varchar[];declare lstr_usersid varchar;
              
			  BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/09/2026 15:28:04*/
			  		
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
				ProjectTeam.tenantid
,tenant.businessname as _tenantName
,ProjectTeam.ProjectTeamid
,ProjectTeam.project
,CAST(_Project.projectname||' '||_Project.projectno AS VARCHAR) as project_master
,ProjectTeam.teammembername
,CAST(__users.username||' '||__users.userrole AS VARCHAR) as teammembername_master
,ProjectTeam.teammemberstatus

				
				,ProjectTeam.createduser,ProjectTeam.createddate,ProjectTeam.modifieduser,ProjectTeam.modifieddate
				FROM  ProjectTeam 
 LEFT OUTER JOIN tenant ON ProjectTeam.tenantid=tenant.tenantid
LEFT OUTER JOIN Project _Project ON ProjectTeam.project=_Project.Projectid
LEFT OUTER JOIN users __users ON ProjectTeam.teammembername=__users.usersid

				WHERE (lvar_tenantid is null or COALESCE(cast(ProjectTeam.tenantid as varchar), '') = Any(lvar_tenantid)) AND ProjectTeam.isdeleted=false

				 ORDER BY ProjectTeam.createddate DESC;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

