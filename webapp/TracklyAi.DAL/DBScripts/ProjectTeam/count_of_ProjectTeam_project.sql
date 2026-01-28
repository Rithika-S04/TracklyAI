
			  CREATE OR REPLACE FUNCTION  "count_of_ProjectTeam_project"
              (pvar_tenantid Varchar
,pvar_project Varchar(1024)
,pvar_teamname Varchar(1024)
,pvar_teammembername Varchar(1024)
,pvar_teammemberstatus Varchar(1024)
)
			  RETURNS TABLE(count bigint,project varchar)
			  AS $BODY$
              declare lvar_tenantid varchar[];declare lstr_usersid varchar;
              
			  BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:01:37*/
			  		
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
			  Count(*),ProjectTeam.project::varchar as project
			  FROM ProjectTeam
			  WHERE (lvar_tenantid is null or COALESCE(cast(ProjectTeam.tenantid as varchar), '') = Any(lvar_tenantid)) AND ProjectTeam.isdeleted=false
AND (pvar_teamname is null or LENGTH(CAST(pvar_teamname as Varchar))=0 or CAST(ProjectTeam.teamname as VARCHAR)=pvar_teamname)
AND (pvar_teammembername is null or LENGTH(CAST(pvar_teammembername as Varchar))=0 or CAST(ProjectTeam.teammembername as VARCHAR)=pvar_teammembername)
AND (pvar_teammemberstatus is null or LENGTH(CAST(pvar_teammemberstatus as Varchar))=0 or CAST(ProjectTeam.teammemberstatus as VARCHAR)=pvar_teammemberstatus)

               GROUP BY ProjectTeam.project;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

