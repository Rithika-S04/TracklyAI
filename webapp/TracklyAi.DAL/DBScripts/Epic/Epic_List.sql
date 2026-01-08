
			  CREATE OR REPLACE FUNCTION  "Epic_List"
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
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:48:10*/
			  		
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
                    FROM  Epic 
 LEFT OUTER JOIN tenant ON Epic.tenantid=tenant.tenantid
LEFT OUTER JOIN Project _Project ON Epic.project=_Project.Projectid
LEFT OUTER JOIN Phase __Phase ON Epic.phase=__Phase.Phaseid
LEFT OUTER JOIN Milestone ___Milestone ON Epic.milestone=___Milestone.Milestoneid
LEFT OUTER JOIN Requirement ____Requirement ON Epic.requirement=____Requirement.Requirementid
LEFT OUTER JOIN users _____users ON Epic.epicowner=_____users.usersid

                    WHERE (lvar_tenantid is null or COALESCE(cast(Epic.tenantid as varchar), '') = Any(lvar_tenantid)) AND Epic.isdeleted=false
 AND ( ((pvar_searchterm is null) or COALESCE(tenant.businessname::varchar,'') ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_Project.projectname||' '||_Project.projectowner||' '||_Project.projectstatus AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(__Phase.phasename||' '||__Phase.status AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(___Milestone.milestonename||' '||___Milestone.milestonestatus AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(____Requirement.requirementtitle||' '||____Requirement.requirementno AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Epic.requirementdescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Epic.linkedrequirement AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Epic.epicname AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Epic.epicdescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Epic.epicpriority AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Epic.epicstatus AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_____users.username||' '||_____users.userrole AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Epic.epicstartdate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Epic.epicduedate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
))                   
                    ,'detail'
                    ,(SELECT json_agg(row_to_json(d)) FROM (
                    SELECT  
                    Epic.tenantid
,tenant.businessname as _tenantName
,Epic.Epicid
,Epic.project
,CAST(_Project.projectname||' '||_Project.projectowner||' '||_Project.projectstatus AS VARCHAR) as project_master
,Epic.phase
,CAST(__Phase.phasename||' '||__Phase.status AS VARCHAR) as phase_master
,Epic.milestone
,CAST(___Milestone.milestonename||' '||___Milestone.milestonestatus AS VARCHAR) as milestone_master
,Epic.requirement
,CAST(____Requirement.requirementtitle||' '||____Requirement.requirementno AS VARCHAR) as requirement_master
,Epic.requirementdescription
,Epic.linkedrequirement
,Epic.epicname
,Epic.epicdescription
,Epic.epicpriority
,Epic.epicstatus
,Epic.epicowner
,CAST(_____users.username||' '||_____users.userrole AS VARCHAR) as epicowner_master
,CAST(COALESCE(to_char(Epic.epicstartdate,'dd/MM/yyyy'),'') AS Varchar) as epicstartdate
,CAST(COALESCE(to_char(Epic.epicduedate,'dd/MM/yyyy'),'') AS Varchar) as epicduedate

                    
                    ,Epic.createduser,Epic.createddate,Epic.modifieduser,Epic.modifieddate
                    FROM  Epic 
 LEFT OUTER JOIN tenant ON Epic.tenantid=tenant.tenantid
LEFT OUTER JOIN Project _Project ON Epic.project=_Project.Projectid
LEFT OUTER JOIN Phase __Phase ON Epic.phase=__Phase.Phaseid
LEFT OUTER JOIN Milestone ___Milestone ON Epic.milestone=___Milestone.Milestoneid
LEFT OUTER JOIN Requirement ____Requirement ON Epic.requirement=____Requirement.Requirementid
LEFT OUTER JOIN users _____users ON Epic.epicowner=_____users.usersid

                    WHERE (lvar_tenantid is null or COALESCE(cast(Epic.tenantid as varchar), '') = Any(lvar_tenantid)) AND Epic.isdeleted=false

                     AND ( ((pvar_searchterm is null) or COALESCE(tenant.businessname::varchar,'') ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_Project.projectname||' '||_Project.projectowner||' '||_Project.projectstatus AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(__Phase.phasename||' '||__Phase.status AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(___Milestone.milestonename||' '||___Milestone.milestonestatus AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(____Requirement.requirementtitle||' '||____Requirement.requirementno AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Epic.requirementdescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Epic.linkedrequirement AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Epic.epicname AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Epic.epicdescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Epic.epicpriority AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Epic.epicstatus AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_____users.username||' '||_____users.userrole AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Epic.epicstartdate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Epic.epicduedate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
) 
                    ORDER BY 
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'project' THEN _Project.projectname||' '||_Project.projectowner||' '||_Project.projectstatus::TEXT
WHEN 'phase' THEN __Phase.phasename||' '||__Phase.status::TEXT
WHEN 'milestone' THEN ___Milestone.milestonename||' '||___Milestone.milestonestatus::TEXT
WHEN 'requirement' THEN ____Requirement.requirementtitle||' '||____Requirement.requirementno::TEXT
WHEN 'requirementdescription' THEN Epic.requirementdescription::TEXT
WHEN 'requirementdescription' THEN Epic.requirementdescription::TEXT
WHEN 'linkedrequirement' THEN Epic.linkedrequirement::TEXT
WHEN 'linkedrequirement' THEN Epic.linkedrequirement::TEXT
WHEN 'epicname' THEN Epic.epicname::TEXT
WHEN 'epicdescription' THEN Epic.epicdescription::TEXT
WHEN 'epicdescription' THEN Epic.epicdescription::TEXT
WHEN 'epicpriority' THEN Epic.epicpriority::TEXT
WHEN 'epicstatus' THEN Epic.epicstatus::TEXT
WHEN 'epicowner' THEN _____users.username||' '||_____users.userrole::TEXT
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC
,
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'epicstartdate' THEN Epic.epicstartdate
WHEN 'epicduedate' THEN Epic.epicduedate
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'project' THEN _Project.projectname||' '||_Project.projectowner||' '||_Project.projectstatus::TEXT
WHEN 'phase' THEN __Phase.phasename||' '||__Phase.status::TEXT
WHEN 'milestone' THEN ___Milestone.milestonename||' '||___Milestone.milestonestatus::TEXT
WHEN 'requirement' THEN ____Requirement.requirementtitle||' '||____Requirement.requirementno::TEXT
WHEN 'requirementdescription' THEN Epic.requirementdescription::TEXT
WHEN 'requirementdescription' THEN Epic.requirementdescription::TEXT
WHEN 'linkedrequirement' THEN Epic.linkedrequirement::TEXT
WHEN 'linkedrequirement' THEN Epic.linkedrequirement::TEXT
WHEN 'epicname' THEN Epic.epicname::TEXT
WHEN 'epicdescription' THEN Epic.epicdescription::TEXT
WHEN 'epicdescription' THEN Epic.epicdescription::TEXT
WHEN 'epicpriority' THEN Epic.epicpriority::TEXT
WHEN 'epicstatus' THEN Epic.epicstatus::TEXT
WHEN 'epicowner' THEN _____users.username||' '||_____users.userrole::TEXT
			
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END DESC
,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'epicstartdate' THEN Epic.epicstartdate
WHEN 'epicduedate' THEN Epic.epicduedate
			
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

