
			  CREATE OR REPLACE FUNCTION  "Story_List"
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
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/09/2026 14:45:02*/
			  		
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
                    FROM  Story 
 LEFT OUTER JOIN tenant ON Story.tenantid=tenant.tenantid
INNER JOIN Project _Project ON Story.project=_Project.Projectid
INNER JOIN Epic __Epic ON Story.epic=__Epic.Epicid
LEFT OUTER JOIN Requirement ___Requirement ON Story.requirement=___Requirement.Requirementid

                    WHERE (lvar_tenantid is null or COALESCE(cast(Story.tenantid as varchar), '') = Any(lvar_tenantid)) AND Story.isdeleted=false
 AND ( ((pvar_searchterm is null) or COALESCE(tenant.businessname::varchar,'') ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_Project.projectname||' '||_Project.projectno AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(__Epic.epicname||' '||__Epic.epicno AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(___Requirement.requirementtitle||' '||___Requirement.requirementno AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Story.storyno AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Story.storytitle AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Story.storydescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Story.userstorystatement AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Story.storystatus AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Story.storytype AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Story.priority AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Story.storypoints AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Story.estimatedhours AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Story.duedate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Story.startdate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
))                   
                    ,'detail'
                    ,(SELECT json_agg(row_to_json(d)) FROM (
                    SELECT  
                    Story.tenantid
,tenant.businessname as _tenantName
,Story.Storyid
,Story.project
,CAST(_Project.projectname||' '||_Project.projectno AS VARCHAR) as project_master
,Story.epic
,CAST(__Epic.epicname||' '||__Epic.epicno AS VARCHAR) as epic_master
,Story.requirement
,CAST(___Requirement.requirementtitle||' '||___Requirement.requirementno AS VARCHAR) as requirement_master
,Story.storyno
,Story.storytitle
,Story.storydescription
,Story.userstorystatement
,Story.storystatus
,Story.storytype
,Story.priority
,Story.storypoints
,Story.estimatedhours
,CAST(COALESCE(to_char(Story.duedate,'dd/MM/yyyy'),'') AS Varchar) as duedate
,CAST(COALESCE(to_char(Story.startdate,'dd/MM/yyyy'),'') AS Varchar) as startdate

                    
                    ,Story.createduser,Story.createddate,Story.modifieduser,Story.modifieddate
                    FROM  Story 
 LEFT OUTER JOIN tenant ON Story.tenantid=tenant.tenantid
INNER JOIN Project _Project ON Story.project=_Project.Projectid
INNER JOIN Epic __Epic ON Story.epic=__Epic.Epicid
LEFT OUTER JOIN Requirement ___Requirement ON Story.requirement=___Requirement.Requirementid

                    WHERE (lvar_tenantid is null or COALESCE(cast(Story.tenantid as varchar), '') = Any(lvar_tenantid)) AND Story.isdeleted=false

                     AND ( ((pvar_searchterm is null) or COALESCE(tenant.businessname::varchar,'') ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_Project.projectname||' '||_Project.projectno AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(__Epic.epicname||' '||__Epic.epicno AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(___Requirement.requirementtitle||' '||___Requirement.requirementno AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Story.storyno AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Story.storytitle AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Story.storydescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Story.userstorystatement AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Story.storystatus AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Story.storytype AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Story.priority AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Story.storypoints AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Story.estimatedhours AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Story.duedate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Story.startdate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
) 
                    ORDER BY 
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'project' THEN _Project.projectname||' '||_Project.projectno::TEXT
WHEN 'epic' THEN __Epic.epicname||' '||__Epic.epicno::TEXT
WHEN 'requirement' THEN ___Requirement.requirementtitle||' '||___Requirement.requirementno::TEXT
WHEN 'storyno' THEN Story.storyno::TEXT
WHEN 'storytitle' THEN Story.storytitle::TEXT
WHEN 'storydescription' THEN Story.storydescription::TEXT
WHEN 'storydescription' THEN Story.storydescription::TEXT
WHEN 'userstorystatement' THEN Story.userstorystatement::TEXT
WHEN 'userstorystatement' THEN Story.userstorystatement::TEXT
WHEN 'storystatus' THEN Story.storystatus::TEXT
WHEN 'storytype' THEN Story.storytype::TEXT
WHEN 'priority' THEN Story.priority::TEXT
WHEN 'storypoints' THEN Story.storypoints::TEXT
WHEN 'estimatedhours' THEN Story.estimatedhours::TEXT
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC
,
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'duedate' THEN Story.duedate
WHEN 'startdate' THEN Story.startdate
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC,
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'priority' THEN Story.priority::NUMERIC
WHEN 'storypoints' THEN Story.storypoints::NUMERIC
WHEN 'estimatedhours' THEN Story.estimatedhours::NUMERIC
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'project' THEN _Project.projectname||' '||_Project.projectno::TEXT
WHEN 'epic' THEN __Epic.epicname||' '||__Epic.epicno::TEXT
WHEN 'requirement' THEN ___Requirement.requirementtitle||' '||___Requirement.requirementno::TEXT
WHEN 'storyno' THEN Story.storyno::TEXT
WHEN 'storytitle' THEN Story.storytitle::TEXT
WHEN 'storydescription' THEN Story.storydescription::TEXT
WHEN 'storydescription' THEN Story.storydescription::TEXT
WHEN 'userstorystatement' THEN Story.userstorystatement::TEXT
WHEN 'userstorystatement' THEN Story.userstorystatement::TEXT
WHEN 'storystatus' THEN Story.storystatus::TEXT
WHEN 'storytype' THEN Story.storytype::TEXT
WHEN 'priority' THEN Story.priority::TEXT
WHEN 'storypoints' THEN Story.storypoints::TEXT
WHEN 'estimatedhours' THEN Story.estimatedhours::TEXT
			
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END DESC
,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'duedate' THEN Story.duedate
WHEN 'startdate' THEN Story.startdate
			
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END DESC
,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'priority' THEN Story.priority::NUMERIC
WHEN 'storypoints' THEN Story.storypoints::NUMERIC
WHEN 'estimatedhours' THEN Story.estimatedhours::NUMERIC
			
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

