
			  CREATE OR REPLACE FUNCTION  "Query_Tool_List"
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
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:59:05*/
			  		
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
                    FROM  QueryTool 
 LEFT OUTER JOIN tenant ON QueryTool.tenantid=tenant.tenantid
LEFT OUTER JOIN Project _Project ON QueryTool.project=_Project.Projectid
LEFT OUTER JOIN users __users ON QueryTool.projectowner=__users.usersid
LEFT OUTER JOIN Task ___Task ON QueryTool.task=___Task.Taskid
LEFT OUTER JOIN DatabaseDetails ____DatabaseDetails ON QueryTool.db=____DatabaseDetails.DatabaseDetailsid

                    WHERE (lvar_tenantid is null or COALESCE(cast(QueryTool.tenantid as varchar), '') = Any(lvar_tenantid)) AND QueryTool.isdeleted=false
 AND ( ((pvar_searchterm is null) or COALESCE(tenant.businessname::varchar,'') ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_Project.projectname AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(QueryTool.projectdescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(__users.username||' '||__users.userrole AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(___Task.tasknumber AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(QueryTool.taskdescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(____DatabaseDetails.environment AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(QueryTool.databaseip AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(QueryTool.password AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(QueryTool.status AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(QueryTool.databasetype AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(QueryTool.isactive AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(QueryTool.portnumber AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(QueryTool.connectionstring AS VARCHAR) ilike pvar_searchterm)
))                   
                    ,'detail'
                    ,(SELECT json_agg(row_to_json(d)) FROM (
                    SELECT  
                    QueryTool.tenantid
,tenant.businessname as _tenantName
,QueryTool.QueryToolid
,QueryTool.project
,CAST(_Project.projectname AS VARCHAR) as project_master
,QueryTool.projectdescription
,QueryTool.projectowner
,CAST(__users.username||' '||__users.userrole AS VARCHAR) as projectowner_master
,QueryTool.task
,CAST(___Task.tasknumber AS VARCHAR) as task_master
,QueryTool.taskdescription
,QueryTool.db
,CAST(____DatabaseDetails.environment AS VARCHAR) as db_master
,QueryTool.databaseip
,QueryTool.password
,QueryTool.status
,QueryTool.databasetype
,QueryTool.isactive
,QueryTool.portnumber
,QueryTool.connectionstring

                    
                    ,QueryTool.createduser,QueryTool.createddate,QueryTool.modifieduser,QueryTool.modifieddate
                    FROM  QueryTool 
 LEFT OUTER JOIN tenant ON QueryTool.tenantid=tenant.tenantid
LEFT OUTER JOIN Project _Project ON QueryTool.project=_Project.Projectid
LEFT OUTER JOIN users __users ON QueryTool.projectowner=__users.usersid
LEFT OUTER JOIN Task ___Task ON QueryTool.task=___Task.Taskid
LEFT OUTER JOIN DatabaseDetails ____DatabaseDetails ON QueryTool.db=____DatabaseDetails.DatabaseDetailsid

                    WHERE (lvar_tenantid is null or COALESCE(cast(QueryTool.tenantid as varchar), '') = Any(lvar_tenantid)) AND QueryTool.isdeleted=false

                     AND ( ((pvar_searchterm is null) or COALESCE(tenant.businessname::varchar,'') ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_Project.projectname AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(QueryTool.projectdescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(__users.username||' '||__users.userrole AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(___Task.tasknumber AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(QueryTool.taskdescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(____DatabaseDetails.environment AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(QueryTool.databaseip AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(QueryTool.password AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(QueryTool.status AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(QueryTool.databasetype AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(QueryTool.isactive AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(QueryTool.portnumber AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(QueryTool.connectionstring AS VARCHAR) ilike pvar_searchterm)
) 
                    ORDER BY 
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'project' THEN _Project.projectname::TEXT
WHEN 'projectdescription' THEN QueryTool.projectdescription::TEXT
WHEN 'projectdescription' THEN QueryTool.projectdescription::TEXT
WHEN 'projectowner' THEN __users.username||' '||__users.userrole::TEXT
WHEN 'task' THEN ___Task.tasknumber::TEXT
WHEN 'taskdescription' THEN QueryTool.taskdescription::TEXT
WHEN 'taskdescription' THEN QueryTool.taskdescription::TEXT
WHEN 'db' THEN ____DatabaseDetails.environment::TEXT
WHEN 'databaseip' THEN QueryTool.databaseip::TEXT
WHEN 'password' THEN QueryTool.password::TEXT
WHEN 'status' THEN QueryTool.status::TEXT
WHEN 'databasetype' THEN QueryTool.databasetype::TEXT
WHEN 'isactive' THEN QueryTool.isactive::TEXT
WHEN 'portnumber' THEN QueryTool.portnumber::TEXT
WHEN 'connectionstring' THEN QueryTool.connectionstring::TEXT
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC
,
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'isactive' THEN QueryTool.isactive
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC,
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'portnumber' THEN QueryTool.portnumber::NUMERIC
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'project' THEN _Project.projectname::TEXT
WHEN 'projectdescription' THEN QueryTool.projectdescription::TEXT
WHEN 'projectdescription' THEN QueryTool.projectdescription::TEXT
WHEN 'projectowner' THEN __users.username||' '||__users.userrole::TEXT
WHEN 'task' THEN ___Task.tasknumber::TEXT
WHEN 'taskdescription' THEN QueryTool.taskdescription::TEXT
WHEN 'taskdescription' THEN QueryTool.taskdescription::TEXT
WHEN 'db' THEN ____DatabaseDetails.environment::TEXT
WHEN 'databaseip' THEN QueryTool.databaseip::TEXT
WHEN 'password' THEN QueryTool.password::TEXT
WHEN 'status' THEN QueryTool.status::TEXT
WHEN 'databasetype' THEN QueryTool.databasetype::TEXT
WHEN 'isactive' THEN QueryTool.isactive::TEXT
WHEN 'portnumber' THEN QueryTool.portnumber::TEXT
WHEN 'connectionstring' THEN QueryTool.connectionstring::TEXT
			
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END DESC
,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'isactive' THEN QueryTool.isactive
			
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END DESC
,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'portnumber' THEN QueryTool.portnumber::NUMERIC
			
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

