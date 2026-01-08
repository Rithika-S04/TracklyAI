
			  CREATE OR REPLACE FUNCTION  "count_of_Modules_project"
              (pvar_tenantid Varchar
,pvar_project Varchar(1024)
,pvar_modulename Varchar(1024)
)
			  RETURNS TABLE(count bigint,project varchar)
			  AS $BODY$
              declare lvar_tenantid varchar[];declare lstr_usersid varchar;
              
			  BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:45:26*/
			  		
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
			  Count(*),Modules.project::varchar as project
			  FROM Modules
			  WHERE (lvar_tenantid is null or COALESCE(cast(Modules.tenantid as varchar), '') = Any(lvar_tenantid)) AND Modules.isdeleted=false
AND (pvar_modulename is null or LENGTH(CAST(pvar_modulename as Varchar))=0 or CAST(Modules.modulename as VARCHAR)=pvar_modulename)

               GROUP BY Modules.project;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

