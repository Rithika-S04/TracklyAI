
			  CREATE OR REPLACE FUNCTION  "Phase_List"
              (pvar_tenantid Varchar
,pvar_pagesize integer
,pvar_pagenumber integer
,pvar_searchterm varchar
,pvar_sort_fields json



                )
			  RETURNS json
			  AS $BODY$
               declare local_sortcolumn_array text[] = (
	                select array_agg(col) from json_to_recordset(pvar_sort_fields) as x(col text, dir text)
                );
                declare local_sortorder_array text[] = (
	                select array_agg(dir) from json_to_recordset(pvar_sort_fields) as x(col text, dir text)	
                );          
              declare lvar_tenantid varchar[];declare lstr_usersid varchar;  
               
          	  BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:48:04*/
			  		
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




                    if(pvar_searchterm is not null and LENGTH(CAST(pvar_searchterm as Varchar)) > 0)
                    then
                    pvar_searchterm := '%' || pvar_searchterm || '%';
                    else
                    pvar_searchterm := null;
                    end if;
              
                    RETURN json_build_object(
                    'count'
                    ,(SELECT  
                    COUNT(*)
                    FROM  Phase 
 LEFT OUTER JOIN tenant ON Phase.tenantid=tenant.tenantid
LEFT OUTER JOIN Project _Project ON Phase.project=_Project.Projectid
LEFT OUTER JOIN users __users ON Phase.phaseowner=__users.usersid

                    WHERE (lvar_tenantid is null or COALESCE(cast(Phase.tenantid as varchar), '') = Any(lvar_tenantid)) AND Phase.isdeleted=false
 AND ( ((pvar_searchterm is null) or COALESCE(tenant.businessname::varchar,'') ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_Project.projectname||' '||_Project.projectowner||' '||_Project.projectstatus AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Phase.phasename AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Phase.phasedescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Phase.phasestartdate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Phase.phaseenddate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(__users.username||' '||__users.userrole AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Phase.priority AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Phase.status AS VARCHAR) ilike pvar_searchterm)
))                   
                    ,'detail'
                    ,(SELECT json_agg(row_to_json(d)) FROM (
                    SELECT  
                    Phase.tenantid
,tenant.businessname as _tenantName
,Phase.Phaseid
,Phase.project
,CAST(_Project.projectname||' '||_Project.projectowner||' '||_Project.projectstatus AS VARCHAR) as project_master
,Phase.phasename
,Phase.phasedescription
,CAST(COALESCE(to_char(Phase.phasestartdate,'dd/MM/yyyy'),'') AS Varchar) as phasestartdate
,CAST(COALESCE(to_char(Phase.phaseenddate,'dd/MM/yyyy'),'') AS Varchar) as phaseenddate
,Phase.phaseowner
,CAST(__users.username||' '||__users.userrole AS VARCHAR) as phaseowner_master
,Phase.priority
,Phase.status

                    
                    ,Phase.createduser,Phase.createddate,Phase.modifieduser,Phase.modifieddate
                    FROM  Phase 
 LEFT OUTER JOIN tenant ON Phase.tenantid=tenant.tenantid
LEFT OUTER JOIN Project _Project ON Phase.project=_Project.Projectid
LEFT OUTER JOIN users __users ON Phase.phaseowner=__users.usersid

                    WHERE (lvar_tenantid is null or COALESCE(cast(Phase.tenantid as varchar), '') = Any(lvar_tenantid)) AND Phase.isdeleted=false

                     AND ( ((pvar_searchterm is null) or COALESCE(tenant.businessname::varchar,'') ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_Project.projectname||' '||_Project.projectowner||' '||_Project.projectstatus AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Phase.phasename AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Phase.phasedescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Phase.phasestartdate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Phase.phaseenddate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(__users.username||' '||__users.userrole AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Phase.priority AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Phase.status AS VARCHAR) ilike pvar_searchterm)
) 
                    ORDER BY 
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'project' THEN _Project.projectname||' '||_Project.projectowner||' '||_Project.projectstatus::TEXT
WHEN 'phasename' THEN Phase.phasename::TEXT
WHEN 'phasedescription' THEN Phase.phasedescription::TEXT
WHEN 'phasedescription' THEN Phase.phasedescription::TEXT
WHEN 'phaseowner' THEN __users.username||' '||__users.userrole::TEXT
WHEN 'priority' THEN Phase.priority::TEXT
WHEN 'status' THEN Phase.status::TEXT
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC
,
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'phasestartdate' THEN Phase.phasestartdate
WHEN 'phaseenddate' THEN Phase.phaseenddate
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'project' THEN _Project.projectname||' '||_Project.projectowner||' '||_Project.projectstatus::TEXT
WHEN 'phasename' THEN Phase.phasename::TEXT
WHEN 'phasedescription' THEN Phase.phasedescription::TEXT
WHEN 'phasedescription' THEN Phase.phasedescription::TEXT
WHEN 'phaseowner' THEN __users.username||' '||__users.userrole::TEXT
WHEN 'priority' THEN Phase.priority::TEXT
WHEN 'status' THEN Phase.status::TEXT
			
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END DESC
,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'phasestartdate' THEN Phase.phasestartdate
WHEN 'phaseenddate' THEN Phase.phaseenddate
			
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END DESC

                    limit pvar_pagesize
                    offset pvar_pagenumber * pvar_pagesize			 	
			 	
                    ) d));
	
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

