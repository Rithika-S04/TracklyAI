
			  CREATE OR REPLACE FUNCTION  "Forum_List"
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
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:47:58*/
			  		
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
                    FROM  Forum 
 LEFT OUTER JOIN tenant ON Forum.tenantid=tenant.tenantid
LEFT OUTER JOIN ForumType _ForumType ON Forum.type=_ForumType.ForumTypeid

                    WHERE (lvar_tenantid is null or COALESCE(cast(Forum.tenantid as varchar), '') = Any(lvar_tenantid)) AND Forum.isdeleted=false
 AND ( ((pvar_searchterm is null) or COALESCE(tenant.businessname::varchar,'') ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Forum.name AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Forum.description AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_ForumType.forumtype AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Forum.orderindex AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Forum.threadcount AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Forum.messagecount AS VARCHAR) ilike pvar_searchterm)
))                   
                    ,'detail'
                    ,(SELECT json_agg(row_to_json(d)) FROM (
                    SELECT  
                    Forum.tenantid
,tenant.businessname as _tenantName
,Forum.Forumid
,Forum.name
,Forum.description
,Forum.type
,CAST(_ForumType.forumtype AS VARCHAR) as type_master
,Forum.orderindex
,Forum.threadcount
,Forum.messagecount

                    
                    ,Forum.createduser,Forum.createddate,Forum.modifieduser,Forum.modifieddate
                    FROM  Forum 
 LEFT OUTER JOIN tenant ON Forum.tenantid=tenant.tenantid
LEFT OUTER JOIN ForumType _ForumType ON Forum.type=_ForumType.ForumTypeid

                    WHERE (lvar_tenantid is null or COALESCE(cast(Forum.tenantid as varchar), '') = Any(lvar_tenantid)) AND Forum.isdeleted=false

                     AND ( ((pvar_searchterm is null) or COALESCE(tenant.businessname::varchar,'') ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Forum.name AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Forum.description AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_ForumType.forumtype AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Forum.orderindex AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Forum.threadcount AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Forum.messagecount AS VARCHAR) ilike pvar_searchterm)
) 
                    ORDER BY 
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'name' THEN Forum.name::TEXT
WHEN 'description' THEN Forum.description::TEXT
WHEN 'description' THEN Forum.description::TEXT
WHEN 'type' THEN _ForumType.forumtype::TEXT
WHEN 'orderindex' THEN Forum.orderindex::TEXT
WHEN 'threadcount' THEN Forum.threadcount::TEXT
WHEN 'messagecount' THEN Forum.messagecount::TEXT
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC
,
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'orderindex' THEN Forum.orderindex::NUMERIC
WHEN 'threadcount' THEN Forum.threadcount::NUMERIC
WHEN 'messagecount' THEN Forum.messagecount::NUMERIC
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'name' THEN Forum.name::TEXT
WHEN 'description' THEN Forum.description::TEXT
WHEN 'description' THEN Forum.description::TEXT
WHEN 'type' THEN _ForumType.forumtype::TEXT
WHEN 'orderindex' THEN Forum.orderindex::TEXT
WHEN 'threadcount' THEN Forum.threadcount::TEXT
WHEN 'messagecount' THEN Forum.messagecount::TEXT
			
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END DESC
,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'orderindex' THEN Forum.orderindex::NUMERIC
WHEN 'threadcount' THEN Forum.threadcount::NUMERIC
WHEN 'messagecount' THEN Forum.messagecount::NUMERIC
			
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

