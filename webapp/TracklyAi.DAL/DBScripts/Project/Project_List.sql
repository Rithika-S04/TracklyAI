
			  CREATE OR REPLACE FUNCTION  "Project_List"
              (pvar_tenantid Varchar
,pvar_projectname Varchar(1024)
,pvar_startdate_automatonfrom Varchar(1024)
,pvar_startdate_automatonto Varchar(1024)
,pvar_estimatedenddate_automatonfrom Varchar(1024)
,pvar_estimatedenddate_automatonto Varchar(1024)
,pvar_actualenddate_automatonfrom Varchar(1024)
,pvar_actualenddate_automatonto Varchar(1024)
,pvar_deadline_automatonfrom Varchar(1024)
,pvar_deadline_automatonto Varchar(1024)
,pvar_healthstatus Varchar(1024)
,pvar_projectstatus Varchar(1024)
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
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/15/2026 23:23:11*/
			  		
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
                    FROM  Project 
 LEFT OUTER JOIN tenant ON Project.tenantid=tenant.tenantid
LEFT OUTER JOIN ProjectTeam _ProjectTeam ON Project.projectowner=_ProjectTeam.ProjectTeamid
LEFT OUTER JOIN users __users ON Project.teammembername=__users.usersid
LEFT OUTER JOIN ProjectType ___ProjectType ON Project.projecttype=___ProjectType.ProjectTypeid
LEFT OUTER JOIN ProjectCategory ____ProjectCategory ON Project.projectcategory=____ProjectCategory.ProjectCategoryid

                    WHERE (lvar_tenantid is null or COALESCE(cast(Project.tenantid as varchar), '') = Any(lvar_tenantid)) AND Project.isdeleted=false
AND (pvar_projectname is null or pvar_projectname ='0' or LENGTH(CAST(pvar_projectname as Varchar))=0 or CAST(Project.projectname as VARCHAR)=pvar_projectname)
 AND(pvar_startdate_automatonfrom IS NULL OR pvar_startdate_automatonfrom = '' OR Project.startdate >= CAST(pvar_startdate_automatonfrom AS TIMESTAMP(3))) 
                                AND (pvar_startdate_automatonto IS NULL OR pvar_startdate_automatonto = '' OR Project.startdate <= CAST(pvar_startdate_automatonto AS TIMESTAMP(3)))
 AND(pvar_estimatedenddate_automatonfrom IS NULL OR pvar_estimatedenddate_automatonfrom = '' OR Project.estimatedenddate >= CAST(pvar_estimatedenddate_automatonfrom AS TIMESTAMP(3))) 
                                AND (pvar_estimatedenddate_automatonto IS NULL OR pvar_estimatedenddate_automatonto = '' OR Project.estimatedenddate <= CAST(pvar_estimatedenddate_automatonto AS TIMESTAMP(3)))
 AND(pvar_actualenddate_automatonfrom IS NULL OR pvar_actualenddate_automatonfrom = '' OR Project.actualenddate >= CAST(pvar_actualenddate_automatonfrom AS TIMESTAMP(3))) 
                                AND (pvar_actualenddate_automatonto IS NULL OR pvar_actualenddate_automatonto = '' OR Project.actualenddate <= CAST(pvar_actualenddate_automatonto AS TIMESTAMP(3)))
 AND(pvar_deadline_automatonfrom IS NULL OR pvar_deadline_automatonfrom = '' OR Project.deadline >= CAST(pvar_deadline_automatonfrom AS TIMESTAMP(3))) 
                                AND (pvar_deadline_automatonto IS NULL OR pvar_deadline_automatonto = '' OR Project.deadline <= CAST(pvar_deadline_automatonto AS TIMESTAMP(3)))
AND (pvar_healthstatus is null or pvar_healthstatus ='0' or LENGTH(CAST(pvar_healthstatus as Varchar))=0 or CAST(Project.healthstatus as VARCHAR)=pvar_healthstatus)
AND (pvar_projectstatus is null or pvar_projectstatus ='0' or LENGTH(CAST(pvar_projectstatus as Varchar))=0 or CAST(Project.projectstatus as VARCHAR)=pvar_projectstatus)
 AND ( ((pvar_searchterm is null) or COALESCE(tenant.businessname::varchar,'') ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Project.projectno AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Project.projectname AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Project.projectdescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_ProjectTeam.teamname||' '||_ProjectTeam.project AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Project.teamname AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(__users.username||' '||__users.userrole AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Project.teammemberstatus AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(___ProjectType.projecttype AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(____ProjectCategory.projectcategory AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Project.startdate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Project.estimatedenddate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Project.actualenddate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Project.deadline,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Project.healthstatus AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Project.projectstatus AS VARCHAR) ilike pvar_searchterm)
))                   
                    ,'detail'
                    ,(SELECT json_agg(row_to_json(d)) FROM (
                    SELECT  
                    Project.tenantid
,tenant.businessname as _tenantName
,Project.Projectid
,Project.projectno
,Project.projectname
,Project.projectdescription
,Project.projectowner
,CAST(_ProjectTeam.teamname||' '||_ProjectTeam.project AS VARCHAR) as projectowner_master
,Project.teamname
,Project.teammembername
,CAST(__users.username||' '||__users.userrole AS VARCHAR) as teammembername_master
,Project.teammemberstatus
,Project.projecttype
,CAST(___ProjectType.projecttype AS VARCHAR) as projecttype_master
,Project.projectcategory
,CAST(____ProjectCategory.projectcategory AS VARCHAR) as projectcategory_master
,CAST(COALESCE(to_char(Project.startdate,'dd/MM/yyyy'),'') AS Varchar) as startdate
,CAST(COALESCE(to_char(Project.estimatedenddate,'dd/MM/yyyy'),'') AS Varchar) as estimatedenddate
,CAST(COALESCE(to_char(Project.actualenddate,'dd/MM/yyyy'),'') AS Varchar) as actualenddate
,CAST(COALESCE(to_char(Project.deadline,'dd/MM/yyyy'),'') AS Varchar) as deadline
,Project.healthstatus
,Project.projectstatus

                    
                    ,Project.createduser,Project.createddate,Project.modifieduser,Project.modifieddate
                    FROM  Project 
 LEFT OUTER JOIN tenant ON Project.tenantid=tenant.tenantid
LEFT OUTER JOIN ProjectTeam _ProjectTeam ON Project.projectowner=_ProjectTeam.ProjectTeamid
LEFT OUTER JOIN users __users ON Project.teammembername=__users.usersid
LEFT OUTER JOIN ProjectType ___ProjectType ON Project.projecttype=___ProjectType.ProjectTypeid
LEFT OUTER JOIN ProjectCategory ____ProjectCategory ON Project.projectcategory=____ProjectCategory.ProjectCategoryid

                    WHERE (lvar_tenantid is null or COALESCE(cast(Project.tenantid as varchar), '') = Any(lvar_tenantid)) AND Project.isdeleted=false
AND (pvar_projectname is null or pvar_projectname ='0' or LENGTH(CAST(pvar_projectname as Varchar))=0 or CAST(Project.projectname as VARCHAR)=pvar_projectname)
 AND(pvar_startdate_automatonfrom IS NULL OR pvar_startdate_automatonfrom = '' OR Project.startdate >= CAST(pvar_startdate_automatonfrom AS TIMESTAMP(3))) 
                                AND (pvar_startdate_automatonto IS NULL OR pvar_startdate_automatonto = '' OR Project.startdate <= CAST(pvar_startdate_automatonto AS TIMESTAMP(3)))
 AND(pvar_estimatedenddate_automatonfrom IS NULL OR pvar_estimatedenddate_automatonfrom = '' OR Project.estimatedenddate >= CAST(pvar_estimatedenddate_automatonfrom AS TIMESTAMP(3))) 
                                AND (pvar_estimatedenddate_automatonto IS NULL OR pvar_estimatedenddate_automatonto = '' OR Project.estimatedenddate <= CAST(pvar_estimatedenddate_automatonto AS TIMESTAMP(3)))
 AND(pvar_actualenddate_automatonfrom IS NULL OR pvar_actualenddate_automatonfrom = '' OR Project.actualenddate >= CAST(pvar_actualenddate_automatonfrom AS TIMESTAMP(3))) 
                                AND (pvar_actualenddate_automatonto IS NULL OR pvar_actualenddate_automatonto = '' OR Project.actualenddate <= CAST(pvar_actualenddate_automatonto AS TIMESTAMP(3)))
 AND(pvar_deadline_automatonfrom IS NULL OR pvar_deadline_automatonfrom = '' OR Project.deadline >= CAST(pvar_deadline_automatonfrom AS TIMESTAMP(3))) 
                                AND (pvar_deadline_automatonto IS NULL OR pvar_deadline_automatonto = '' OR Project.deadline <= CAST(pvar_deadline_automatonto AS TIMESTAMP(3)))
AND (pvar_healthstatus is null or pvar_healthstatus ='0' or LENGTH(CAST(pvar_healthstatus as Varchar))=0 or CAST(Project.healthstatus as VARCHAR)=pvar_healthstatus)
AND (pvar_projectstatus is null or pvar_projectstatus ='0' or LENGTH(CAST(pvar_projectstatus as Varchar))=0 or CAST(Project.projectstatus as VARCHAR)=pvar_projectstatus)

                     AND ( ((pvar_searchterm is null) or COALESCE(tenant.businessname::varchar,'') ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Project.projectno AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Project.projectname AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Project.projectdescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_ProjectTeam.teamname||' '||_ProjectTeam.project AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Project.teamname AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(__users.username||' '||__users.userrole AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Project.teammemberstatus AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(___ProjectType.projecttype AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(____ProjectCategory.projectcategory AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Project.startdate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Project.estimatedenddate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Project.actualenddate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Project.deadline,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Project.healthstatus AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Project.projectstatus AS VARCHAR) ilike pvar_searchterm)
) 
                    ORDER BY 
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'projectno' THEN Project.projectno::TEXT
WHEN 'projectno' THEN Project.projectno::TEXT
WHEN 'projectname' THEN Project.projectname::TEXT
WHEN 'projectdescription' THEN Project.projectdescription::TEXT
WHEN 'projectdescription' THEN Project.projectdescription::TEXT
WHEN 'projectowner' THEN _ProjectTeam.teamname||' '||_ProjectTeam.project::TEXT
WHEN 'teamname' THEN Project.teamname::TEXT
WHEN 'teammembername' THEN __users.username||' '||__users.userrole::TEXT
WHEN 'teammemberstatus' THEN Project.teammemberstatus::TEXT
WHEN 'projecttype' THEN ___ProjectType.projecttype::TEXT
WHEN 'projectcategory' THEN ____ProjectCategory.projectcategory::TEXT
WHEN 'healthstatus' THEN Project.healthstatus::TEXT
WHEN 'projectstatus' THEN Project.projectstatus::TEXT
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC
,
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'startdate' THEN Project.startdate
WHEN 'estimatedenddate' THEN Project.estimatedenddate
WHEN 'actualenddate' THEN Project.actualenddate
WHEN 'deadline' THEN Project.deadline
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'projectno' THEN Project.projectno::TEXT
WHEN 'projectno' THEN Project.projectno::TEXT
WHEN 'projectname' THEN Project.projectname::TEXT
WHEN 'projectdescription' THEN Project.projectdescription::TEXT
WHEN 'projectdescription' THEN Project.projectdescription::TEXT
WHEN 'projectowner' THEN _ProjectTeam.teamname||' '||_ProjectTeam.project::TEXT
WHEN 'teamname' THEN Project.teamname::TEXT
WHEN 'teammembername' THEN __users.username||' '||__users.userrole::TEXT
WHEN 'teammemberstatus' THEN Project.teammemberstatus::TEXT
WHEN 'projecttype' THEN ___ProjectType.projecttype::TEXT
WHEN 'projectcategory' THEN ____ProjectCategory.projectcategory::TEXT
WHEN 'healthstatus' THEN Project.healthstatus::TEXT
WHEN 'projectstatus' THEN Project.projectstatus::TEXT
			
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END DESC
,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'startdate' THEN Project.startdate
WHEN 'estimatedenddate' THEN Project.estimatedenddate
WHEN 'actualenddate' THEN Project.actualenddate
WHEN 'deadline' THEN Project.deadline
			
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

