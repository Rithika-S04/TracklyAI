
			  CREATE OR REPLACE FUNCTION  "Sprint_List"
              (pvar_tenantid Varchar
)
			  RETURNS TABLE(tenantid uuid
,_tenantName Varchar(128)
,Sprintid uuid
,project uuid,project_master Varchar,sprintname Varchar,sprintstartdate Varchar,sprintenddate Varchar,sprintgoal text,sprintvelocity int,sprintstatus Varchar,teammember Varchar,retrospectivenote text,sprintreviewdate Varchar,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
)
			  AS $BODY$
              declare lvar_tenantid varchar[];declare lstr_usersid varchar;
              
			  BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:48:17*/
			  		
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
				Sprint.tenantid
,tenant.businessname as _tenantName
,Sprint.Sprintid
,Sprint.project
,CAST(_Project.projectname||' '||_Project.projectowner||' '||_Project.projectstatus AS VARCHAR) as project_master
,Sprint.sprintname
,CAST(COALESCE(to_char(Sprint.sprintstartdate,'dd/MM/yyyy'),'') AS Varchar) as sprintstartdate
,CAST(COALESCE(to_char(Sprint.sprintenddate,'dd/MM/yyyy'),'') AS Varchar) as sprintenddate
,Sprint.sprintgoal
,Sprint.sprintvelocity
,Sprint.sprintstatus
,Sprint.teammember
,Sprint.retrospectivenote
,CAST(COALESCE(to_char(Sprint.sprintreviewdate,'dd/MM/yyyy'),'') AS Varchar) as sprintreviewdate

				
				,Sprint.createduser,Sprint.createddate,Sprint.modifieduser,Sprint.modifieddate
				FROM  Sprint 
 LEFT OUTER JOIN tenant ON Sprint.tenantid=tenant.tenantid
LEFT OUTER JOIN Project _Project ON Sprint.project=_Project.Projectid

				WHERE (lvar_tenantid is null or COALESCE(cast(Sprint.tenantid as varchar), '') = Any(lvar_tenantid)) AND Sprint.isdeleted=false

				 ORDER BY Sprint.createddate DESC;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

