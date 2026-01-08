
			  CREATE OR REPLACE FUNCTION  "Modules_List"
              (pvar_tenantid Varchar
,pvar_project Varchar(1024)
,pvar_modulename Varchar(1024)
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
                    FROM  Modules 
 LEFT OUTER JOIN tenant ON Modules.tenantid=tenant.tenantid
LEFT OUTER JOIN Project _Project ON Modules.project=_Project.Projectid

                    WHERE (lvar_tenantid is null or COALESCE(cast(Modules.tenantid as varchar), '') = Any(lvar_tenantid)) AND Modules.isdeleted=false
AND (pvar_project is null or pvar_project ='0' or LENGTH(CAST(pvar_project as Varchar))=0 or CAST(Modules.project as VARCHAR)=pvar_project)
AND (pvar_modulename is null or pvar_modulename ='0' or LENGTH(CAST(pvar_modulename as Varchar))=0 or CAST(Modules.modulename as VARCHAR)=pvar_modulename)
 AND ( ((pvar_searchterm is null) or COALESCE(tenant.businessname::varchar,'') ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_Project.projectname AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Modules.modulename AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Modules.moduledescription AS VARCHAR) ilike pvar_searchterm)
))                   
                    ,'detail'
                    ,(SELECT json_agg(row_to_json(d)) FROM (
                    SELECT  
                    Modules.tenantid
,tenant.businessname as _tenantName
,Modules.Modulesid
,Modules.project
,CAST(_Project.projectname AS VARCHAR) as project_master
,Modules.modulename
,Modules.moduledescription

                    
                    ,Modules.createduser,Modules.createddate,Modules.modifieduser,Modules.modifieddate
                    FROM  Modules 
 LEFT OUTER JOIN tenant ON Modules.tenantid=tenant.tenantid
LEFT OUTER JOIN Project _Project ON Modules.project=_Project.Projectid

                    WHERE (lvar_tenantid is null or COALESCE(cast(Modules.tenantid as varchar), '') = Any(lvar_tenantid)) AND Modules.isdeleted=false
AND (pvar_project is null or pvar_project ='0' or LENGTH(CAST(pvar_project as Varchar))=0 or CAST(Modules.project as VARCHAR)=pvar_project)
AND (pvar_modulename is null or pvar_modulename ='0' or LENGTH(CAST(pvar_modulename as Varchar))=0 or CAST(Modules.modulename as VARCHAR)=pvar_modulename)

                     AND ( ((pvar_searchterm is null) or COALESCE(tenant.businessname::varchar,'') ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_Project.projectname AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Modules.modulename AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Modules.moduledescription AS VARCHAR) ilike pvar_searchterm)
) 
                    ORDER BY 
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'project' THEN _Project.projectname::TEXT
WHEN 'modulename' THEN Modules.modulename::TEXT
WHEN 'moduledescription' THEN Modules.moduledescription::TEXT
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC
,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'project' THEN _Project.projectname::TEXT
WHEN 'modulename' THEN Modules.modulename::TEXT
WHEN 'moduledescription' THEN Modules.moduledescription::TEXT
			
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

