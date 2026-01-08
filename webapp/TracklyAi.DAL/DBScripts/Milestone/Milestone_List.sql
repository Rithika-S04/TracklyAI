
			  CREATE OR REPLACE FUNCTION  "Milestone_List"
              (pvar_tenantid Varchar
,pvar_milestonename Varchar(1024)
,pvar_assignedto Varchar(1024)
,pvar_priority Varchar(1024)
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
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:47:35*/
			  		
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


if(pvar_assignedto is null or LENGTH(pvar_assignedto)=0)
                                then
                                SELECT string_agg(Milestone.assignedto::text, ',') into pvar_assignedto FROM Milestone;
                                pvar_assignedto := '' || pvar_assignedto || '';
                                end if;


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
                    FROM  Milestone 
 LEFT OUTER JOIN tenant ON Milestone.tenantid=tenant.tenantid
LEFT OUTER JOIN Project _Project ON Milestone.project=_Project.Projectid

                    WHERE (lvar_tenantid is null or COALESCE(cast(Milestone.tenantid as varchar), '') = Any(lvar_tenantid)) AND Milestone.isdeleted=false
AND (pvar_milestonename is null or pvar_milestonename ='0' or LENGTH(CAST(pvar_milestonename as Varchar))=0 or CAST(Milestone.milestonename as VARCHAR)=pvar_milestonename)
 AND exists  (SELECT *  FROM regexp_split_to_table(lower(Milestone.assignedto) , ',')  WHERE regexp_split_to_table IN (SELECT regexp_split_to_table FROM regexp_split_to_table(lower(pvar_assignedto), ',')))
AND (pvar_priority is null or pvar_priority ='0' or LENGTH(CAST(pvar_priority as Varchar))=0 or CAST(Milestone.priority as VARCHAR)=pvar_priority)
 AND ( ((pvar_searchterm is null) or COALESCE(tenant.businessname::varchar,'') ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_Project.projectname||' '||_Project.projectowner||' '||_Project.projectstatus AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Milestone.milestoneno AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Milestone.milestonename AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Milestone.milestonedescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Milestone.milestonestartdate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Milestone.milestoneduedate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Milestone.assignedto AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Milestone.priority AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Milestone.milestonestatus AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Milestone.milestoneattachment AS VARCHAR) ilike pvar_searchterm)
))                   
                    ,'detail'
                    ,(SELECT json_agg(row_to_json(d)) FROM (
                    SELECT  
                    Milestone.tenantid
,tenant.businessname as _tenantName
,Milestone.Milestoneid
,Milestone.project
,CAST(_Project.projectname||' '||_Project.projectowner||' '||_Project.projectstatus AS VARCHAR) as project_master
,Milestone.milestoneno
,Milestone.milestonename
,Milestone.milestonedescription
,CAST(COALESCE(to_char(Milestone.milestonestartdate,'dd/MM/yyyy'),'') AS Varchar) as milestonestartdate
,CAST(COALESCE(to_char(Milestone.milestoneduedate,'dd/MM/yyyy'),'') AS Varchar) as milestoneduedate
,Milestone.assignedto
,Milestone.priority
,Milestone.milestonestatus
,Milestone.milestoneattachment

                    
                    ,Milestone.createduser,Milestone.createddate,Milestone.modifieduser,Milestone.modifieddate
                    FROM  Milestone 
 LEFT OUTER JOIN tenant ON Milestone.tenantid=tenant.tenantid
LEFT OUTER JOIN Project _Project ON Milestone.project=_Project.Projectid

                    WHERE (lvar_tenantid is null or COALESCE(cast(Milestone.tenantid as varchar), '') = Any(lvar_tenantid)) AND Milestone.isdeleted=false
AND (pvar_milestonename is null or pvar_milestonename ='0' or LENGTH(CAST(pvar_milestonename as Varchar))=0 or CAST(Milestone.milestonename as VARCHAR)=pvar_milestonename)
 AND exists  (SELECT *  FROM regexp_split_to_table(lower(Milestone.assignedto) , ',')  WHERE regexp_split_to_table IN (SELECT regexp_split_to_table FROM regexp_split_to_table(lower(pvar_assignedto), ',')))
AND (pvar_priority is null or pvar_priority ='0' or LENGTH(CAST(pvar_priority as Varchar))=0 or CAST(Milestone.priority as VARCHAR)=pvar_priority)

                     AND ( ((pvar_searchterm is null) or COALESCE(tenant.businessname::varchar,'') ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_Project.projectname||' '||_Project.projectowner||' '||_Project.projectstatus AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Milestone.milestoneno AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Milestone.milestonename AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Milestone.milestonedescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Milestone.milestonestartdate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Milestone.milestoneduedate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Milestone.assignedto AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Milestone.priority AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Milestone.milestonestatus AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Milestone.milestoneattachment AS VARCHAR) ilike pvar_searchterm)
) 
                    ORDER BY 
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'project' THEN _Project.projectname||' '||_Project.projectowner||' '||_Project.projectstatus::TEXT
WHEN 'milestoneno' THEN Milestone.milestoneno::TEXT
WHEN 'milestoneno' THEN Milestone.milestoneno::TEXT
WHEN 'milestonename' THEN Milestone.milestonename::TEXT
WHEN 'milestonedescription' THEN Milestone.milestonedescription::TEXT
WHEN 'milestonedescription' THEN Milestone.milestonedescription::TEXT
WHEN 'assignedto' THEN Milestone.assignedto::TEXT
WHEN 'assignedto' THEN Milestone.assignedto::TEXT
WHEN 'priority' THEN Milestone.priority::TEXT
WHEN 'milestonestatus' THEN Milestone.milestonestatus::TEXT
WHEN 'milestoneattachment' THEN Milestone.milestoneattachment::TEXT
WHEN 'milestoneattachment' THEN Milestone.milestoneattachment::TEXT
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC
,
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'milestonestartdate' THEN Milestone.milestonestartdate
WHEN 'milestoneduedate' THEN Milestone.milestoneduedate
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'project' THEN _Project.projectname||' '||_Project.projectowner||' '||_Project.projectstatus::TEXT
WHEN 'milestoneno' THEN Milestone.milestoneno::TEXT
WHEN 'milestoneno' THEN Milestone.milestoneno::TEXT
WHEN 'milestonename' THEN Milestone.milestonename::TEXT
WHEN 'milestonedescription' THEN Milestone.milestonedescription::TEXT
WHEN 'milestonedescription' THEN Milestone.milestonedescription::TEXT
WHEN 'assignedto' THEN Milestone.assignedto::TEXT
WHEN 'assignedto' THEN Milestone.assignedto::TEXT
WHEN 'priority' THEN Milestone.priority::TEXT
WHEN 'milestonestatus' THEN Milestone.milestonestatus::TEXT
WHEN 'milestoneattachment' THEN Milestone.milestoneattachment::TEXT
WHEN 'milestoneattachment' THEN Milestone.milestoneattachment::TEXT
			
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END DESC
,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'milestonestartdate' THEN Milestone.milestonestartdate
WHEN 'milestoneduedate' THEN Milestone.milestoneduedate
			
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

