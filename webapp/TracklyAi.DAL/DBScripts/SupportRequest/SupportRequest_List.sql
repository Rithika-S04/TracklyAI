
			  CREATE OR REPLACE FUNCTION  "SupportRequest_List"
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
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:45:54*/
			  		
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
                    FROM  SupportRequest 
 LEFT OUTER JOIN tenant ON SupportRequest.tenantid=tenant.tenantid
LEFT OUTER JOIN Project _Project ON SupportRequest.project=_Project.Projectid
LEFT OUTER JOIN Modules __Modules ON SupportRequest.projectmodule=__Modules.Modulesid

                    WHERE (lvar_tenantid is null or COALESCE(cast(SupportRequest.tenantid as varchar), '') = Any(lvar_tenantid)) AND SupportRequest.isdeleted=false
 AND ( ((pvar_searchterm is null) or COALESCE(tenant.businessname::varchar,'') ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_Project.projectname AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(SupportRequest.projectdescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(SupportRequest.status AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(__Modules.modulename AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(SupportRequest.description AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(SupportRequest.supportno AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(SupportRequest.supporttitle AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(SupportRequest.supportdescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(SupportRequest.attachement AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(SupportRequest.severity AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(SupportRequest.raiseddate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
))                   
                    ,'detail'
                    ,(SELECT json_agg(row_to_json(d)) FROM (
                    SELECT  
                    SupportRequest.tenantid
,tenant.businessname as _tenantName
,SupportRequest.SupportRequestid
,SupportRequest.project
,CAST(_Project.projectname AS VARCHAR) as project_master
,SupportRequest.projectdescription
,SupportRequest.status
,SupportRequest.projectmodule
,CAST(__Modules.modulename AS VARCHAR) as projectmodule_master
,SupportRequest.description
,SupportRequest.supportno
,SupportRequest.supporttitle
,SupportRequest.supportdescription
,SupportRequest.attachement
,SupportRequest.severity
,CAST(COALESCE(to_char(SupportRequest.raiseddate,'dd/MM/yyyy'),'') AS Varchar) as raiseddate

                    
                    ,SupportRequest.createduser,SupportRequest.createddate,SupportRequest.modifieduser,SupportRequest.modifieddate
                    FROM  SupportRequest 
 LEFT OUTER JOIN tenant ON SupportRequest.tenantid=tenant.tenantid
LEFT OUTER JOIN Project _Project ON SupportRequest.project=_Project.Projectid
LEFT OUTER JOIN Modules __Modules ON SupportRequest.projectmodule=__Modules.Modulesid

                    WHERE (lvar_tenantid is null or COALESCE(cast(SupportRequest.tenantid as varchar), '') = Any(lvar_tenantid)) AND SupportRequest.isdeleted=false

                     AND ( ((pvar_searchterm is null) or COALESCE(tenant.businessname::varchar,'') ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_Project.projectname AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(SupportRequest.projectdescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(SupportRequest.status AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(__Modules.modulename AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(SupportRequest.description AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(SupportRequest.supportno AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(SupportRequest.supporttitle AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(SupportRequest.supportdescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(SupportRequest.attachement AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(SupportRequest.severity AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(SupportRequest.raiseddate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
) 
                    ORDER BY 
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'project' THEN _Project.projectname::TEXT
WHEN 'projectdescription' THEN SupportRequest.projectdescription::TEXT
WHEN 'projectdescription' THEN SupportRequest.projectdescription::TEXT
WHEN 'status' THEN SupportRequest.status::TEXT
WHEN 'projectmodule' THEN __Modules.modulename::TEXT
WHEN 'description' THEN SupportRequest.description::TEXT
WHEN 'supportno' THEN SupportRequest.supportno::TEXT
WHEN 'supportno' THEN SupportRequest.supportno::TEXT
WHEN 'supporttitle' THEN SupportRequest.supporttitle::TEXT
WHEN 'supportdescription' THEN SupportRequest.supportdescription::TEXT
WHEN 'supportdescription' THEN SupportRequest.supportdescription::TEXT
WHEN 'attachement' THEN SupportRequest.attachement::TEXT
WHEN 'attachement' THEN SupportRequest.attachement::TEXT
WHEN 'severity' THEN SupportRequest.severity::TEXT
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC
,
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'raiseddate' THEN SupportRequest.raiseddate
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'project' THEN _Project.projectname::TEXT
WHEN 'projectdescription' THEN SupportRequest.projectdescription::TEXT
WHEN 'projectdescription' THEN SupportRequest.projectdescription::TEXT
WHEN 'status' THEN SupportRequest.status::TEXT
WHEN 'projectmodule' THEN __Modules.modulename::TEXT
WHEN 'description' THEN SupportRequest.description::TEXT
WHEN 'supportno' THEN SupportRequest.supportno::TEXT
WHEN 'supportno' THEN SupportRequest.supportno::TEXT
WHEN 'supporttitle' THEN SupportRequest.supporttitle::TEXT
WHEN 'supportdescription' THEN SupportRequest.supportdescription::TEXT
WHEN 'supportdescription' THEN SupportRequest.supportdescription::TEXT
WHEN 'attachement' THEN SupportRequest.attachement::TEXT
WHEN 'attachement' THEN SupportRequest.attachement::TEXT
WHEN 'severity' THEN SupportRequest.severity::TEXT
			
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END DESC
,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'raiseddate' THEN SupportRequest.raiseddate
			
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

