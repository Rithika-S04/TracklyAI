
			  CREATE OR REPLACE FUNCTION  "Sprint_List"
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
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/09/2026 08:53:47*/
			  		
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
                    FROM  Sprint 
 LEFT OUTER JOIN tenant ON Sprint.tenantid=tenant.tenantid
LEFT OUTER JOIN Project _Project ON Sprint.project=_Project.Projectid

                    WHERE (lvar_tenantid is null or COALESCE(cast(Sprint.tenantid as varchar), '') = Any(lvar_tenantid)) AND Sprint.isdeleted=false
 AND ( ((pvar_searchterm is null) or COALESCE(tenant.businessname::varchar,'') ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_Project.projectname||' '||_Project.projectno AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Sprint.sprintno AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Sprint.sprintname AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Sprint.sprintstartdate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Sprint.sprintenddate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Sprint.sprintgoal AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Sprint.sprintvelocity AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Sprint.sprintstatus AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Sprint.teammember AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Sprint.retrospectivenote AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Sprint.sprintreviewdate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Sprint.epic AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Sprint.story AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Sprint.task AS VARCHAR) ilike pvar_searchterm)
))                   
                    ,'detail'
                    ,(SELECT json_agg(row_to_json(d)) FROM (
                    SELECT  
                    Sprint.tenantid
,tenant.businessname as _tenantName
,Sprint.Sprintid
,Sprint.project
,CAST(_Project.projectname||' '||_Project.projectno AS VARCHAR) as project_master
,Sprint.sprintno
,Sprint.sprintname
,CAST(COALESCE(to_char(Sprint.sprintstartdate,'dd/MM/yyyy'),'') AS Varchar) as sprintstartdate
,CAST(COALESCE(to_char(Sprint.sprintenddate,'dd/MM/yyyy'),'') AS Varchar) as sprintenddate
,Sprint.sprintgoal
,Sprint.sprintvelocity
,Sprint.sprintstatus
,Sprint.teammember
,Sprint.retrospectivenote
,CAST(COALESCE(to_char(Sprint.sprintreviewdate,'dd/MM/yyyy'),'') AS Varchar) as sprintreviewdate
,Sprint.epic
,Sprint.story
,Sprint.task

                    
                    ,Sprint.createduser,Sprint.createddate,Sprint.modifieduser,Sprint.modifieddate
                    FROM  Sprint 
 LEFT OUTER JOIN tenant ON Sprint.tenantid=tenant.tenantid
LEFT OUTER JOIN Project _Project ON Sprint.project=_Project.Projectid

                    WHERE (lvar_tenantid is null or COALESCE(cast(Sprint.tenantid as varchar), '') = Any(lvar_tenantid)) AND Sprint.isdeleted=false

                     AND ( ((pvar_searchterm is null) or COALESCE(tenant.businessname::varchar,'') ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_Project.projectname||' '||_Project.projectno AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Sprint.sprintno AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Sprint.sprintname AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Sprint.sprintstartdate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Sprint.sprintenddate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Sprint.sprintgoal AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Sprint.sprintvelocity AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Sprint.sprintstatus AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Sprint.teammember AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Sprint.retrospectivenote AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Sprint.sprintreviewdate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Sprint.epic AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Sprint.story AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Sprint.task AS VARCHAR) ilike pvar_searchterm)
) 
                    ORDER BY 
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'project' THEN _Project.projectname||' '||_Project.projectno::TEXT
WHEN 'sprintno' THEN Sprint.sprintno::TEXT
WHEN 'sprintno' THEN Sprint.sprintno::TEXT
WHEN 'sprintname' THEN Sprint.sprintname::TEXT
WHEN 'sprintgoal' THEN Sprint.sprintgoal::TEXT
WHEN 'sprintgoal' THEN Sprint.sprintgoal::TEXT
WHEN 'sprintvelocity' THEN Sprint.sprintvelocity::TEXT
WHEN 'sprintstatus' THEN Sprint.sprintstatus::TEXT
WHEN 'teammember' THEN Sprint.teammember::TEXT
WHEN 'teammember' THEN Sprint.teammember::TEXT
WHEN 'retrospectivenote' THEN Sprint.retrospectivenote::TEXT
WHEN 'retrospectivenote' THEN Sprint.retrospectivenote::TEXT
WHEN 'epic' THEN Sprint.epic::TEXT
WHEN 'epic' THEN Sprint.epic::TEXT
WHEN 'story' THEN Sprint.story::TEXT
WHEN 'story' THEN Sprint.story::TEXT
WHEN 'task' THEN Sprint.task::TEXT
WHEN 'task' THEN Sprint.task::TEXT
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC
,
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'sprintstartdate' THEN Sprint.sprintstartdate
WHEN 'sprintenddate' THEN Sprint.sprintenddate
WHEN 'sprintreviewdate' THEN Sprint.sprintreviewdate
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC,
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'sprintvelocity' THEN Sprint.sprintvelocity::NUMERIC
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'project' THEN _Project.projectname||' '||_Project.projectno::TEXT
WHEN 'sprintno' THEN Sprint.sprintno::TEXT
WHEN 'sprintno' THEN Sprint.sprintno::TEXT
WHEN 'sprintname' THEN Sprint.sprintname::TEXT
WHEN 'sprintgoal' THEN Sprint.sprintgoal::TEXT
WHEN 'sprintgoal' THEN Sprint.sprintgoal::TEXT
WHEN 'sprintvelocity' THEN Sprint.sprintvelocity::TEXT
WHEN 'sprintstatus' THEN Sprint.sprintstatus::TEXT
WHEN 'teammember' THEN Sprint.teammember::TEXT
WHEN 'teammember' THEN Sprint.teammember::TEXT
WHEN 'retrospectivenote' THEN Sprint.retrospectivenote::TEXT
WHEN 'retrospectivenote' THEN Sprint.retrospectivenote::TEXT
WHEN 'epic' THEN Sprint.epic::TEXT
WHEN 'epic' THEN Sprint.epic::TEXT
WHEN 'story' THEN Sprint.story::TEXT
WHEN 'story' THEN Sprint.story::TEXT
WHEN 'task' THEN Sprint.task::TEXT
WHEN 'task' THEN Sprint.task::TEXT
			
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END DESC
,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'sprintstartdate' THEN Sprint.sprintstartdate
WHEN 'sprintenddate' THEN Sprint.sprintenddate
WHEN 'sprintreviewdate' THEN Sprint.sprintreviewdate
			
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END DESC
,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'sprintvelocity' THEN Sprint.sprintvelocity::NUMERIC
			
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

