
			  CREATE OR REPLACE FUNCTION  "PR_List"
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
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:45:58*/
			  		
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
                    FROM  PR 
 LEFT OUTER JOIN tenant ON PR.tenantid=tenant.tenantid

                    WHERE (lvar_tenantid is null or COALESCE(cast(PR.tenantid as varchar), '') = Any(lvar_tenantid)) AND PR.isdeleted=false
 AND ( ((pvar_searchterm is null) or COALESCE(tenant.businessname::varchar,'') ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(PR.sourcebranch AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(PR.targetbranch AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(PR.title AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(PR.description AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(PR.assignee AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(PR.reviewer AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(PR.label AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(PR.mergecanstart AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(PR.scheduleddate,'dd/MM/yyyy HH24:MI'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(PR.commits AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(PR.changes AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(PR.reviewcomment AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(PR.mergedby AS VARCHAR) ilike pvar_searchterm)
))                   
                    ,'detail'
                    ,(SELECT json_agg(row_to_json(d)) FROM (
                    SELECT  
                    PR.tenantid
,tenant.businessname as _tenantName
,PR.PRid
,PR.sourcebranch
,PR.targetbranch
,PR.title
,PR.description
,PR.assignee
,PR.reviewer
,PR.label
,PR.mergecanstart
,CAST(COALESCE(to_char(PR.scheduleddate,'dd/MM/yyyy HH24:MI'),'') AS Varchar) as scheduleddate
,PR.commits
,PR.changes
,PR.reviewcomment
,PR.mergedby

                    
                    ,PR.createduser,PR.createddate,PR.modifieduser,PR.modifieddate
                    FROM  PR 
 LEFT OUTER JOIN tenant ON PR.tenantid=tenant.tenantid

                    WHERE (lvar_tenantid is null or COALESCE(cast(PR.tenantid as varchar), '') = Any(lvar_tenantid)) AND PR.isdeleted=false

                     AND ( ((pvar_searchterm is null) or COALESCE(tenant.businessname::varchar,'') ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(PR.sourcebranch AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(PR.targetbranch AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(PR.title AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(PR.description AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(PR.assignee AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(PR.reviewer AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(PR.label AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(PR.mergecanstart AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(PR.scheduleddate,'dd/MM/yyyy HH24:MI'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(PR.commits AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(PR.changes AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(PR.reviewcomment AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(PR.mergedby AS VARCHAR) ilike pvar_searchterm)
) 
                    ORDER BY 
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'sourcebranch' THEN PR.sourcebranch::TEXT
WHEN 'targetbranch' THEN PR.targetbranch::TEXT
WHEN 'title' THEN PR.title::TEXT
WHEN 'description' THEN PR.description::TEXT
WHEN 'description' THEN PR.description::TEXT
WHEN 'assignee' THEN PR.assignee::TEXT
WHEN 'reviewer' THEN PR.reviewer::TEXT
WHEN 'label' THEN PR.label::TEXT
WHEN 'label' THEN PR.label::TEXT
WHEN 'mergecanstart' THEN PR.mergecanstart::TEXT
WHEN 'commits' THEN PR.commits::TEXT
WHEN 'commits' THEN PR.commits::TEXT
WHEN 'changes' THEN PR.changes::TEXT
WHEN 'changes' THEN PR.changes::TEXT
WHEN 'reviewcomment' THEN PR.reviewcomment::TEXT
WHEN 'reviewcomment' THEN PR.reviewcomment::TEXT
WHEN 'mergedby' THEN PR.mergedby::TEXT
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC
,
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'scheduleddate' THEN PR.scheduleddate
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'sourcebranch' THEN PR.sourcebranch::TEXT
WHEN 'targetbranch' THEN PR.targetbranch::TEXT
WHEN 'title' THEN PR.title::TEXT
WHEN 'description' THEN PR.description::TEXT
WHEN 'description' THEN PR.description::TEXT
WHEN 'assignee' THEN PR.assignee::TEXT
WHEN 'reviewer' THEN PR.reviewer::TEXT
WHEN 'label' THEN PR.label::TEXT
WHEN 'label' THEN PR.label::TEXT
WHEN 'mergecanstart' THEN PR.mergecanstart::TEXT
WHEN 'commits' THEN PR.commits::TEXT
WHEN 'commits' THEN PR.commits::TEXT
WHEN 'changes' THEN PR.changes::TEXT
WHEN 'changes' THEN PR.changes::TEXT
WHEN 'reviewcomment' THEN PR.reviewcomment::TEXT
WHEN 'reviewcomment' THEN PR.reviewcomment::TEXT
WHEN 'mergedby' THEN PR.mergedby::TEXT
			
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END DESC
,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'scheduleddate' THEN PR.scheduleddate
			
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

