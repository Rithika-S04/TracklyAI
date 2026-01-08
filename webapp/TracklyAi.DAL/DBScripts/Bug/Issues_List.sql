
			  CREATE OR REPLACE FUNCTION  "Issues_List"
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
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:46:09*/
			  		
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
                    FROM  Bug 
 LEFT OUTER JOIN tenant ON Bug.tenantid=tenant.tenantid
LEFT OUTER JOIN Project _Project ON Bug.project=_Project.Projectid
LEFT OUTER JOIN Modules __Modules ON Bug.modules=__Modules.Modulesid
LEFT OUTER JOIN users ___users ON Bug.reportedby=___users.usersid

                    WHERE (lvar_tenantid is null or COALESCE(cast(Bug.tenantid as varchar), '') = Any(lvar_tenantid)) AND Bug.isdeleted=false
 AND ( ((pvar_searchterm is null) or COALESCE(tenant.businessname::varchar,'') ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Bug.issueno AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_Project.projectname AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(__Modules.project AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Bug.modulename AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Bug.issuetitle AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Bug.issuedescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Bug.issuescreenshort AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Bug.issuetype AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(___users.username||' '||___users.userrole AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Bug.reporteddate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Bug.istriagged AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Bug.reviewstatus AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Bug.revieweddate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Bug.testerstatus AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Bug.testercomment AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Bug.results AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Bug.testingcloseddate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
))                   
                    ,'detail'
                    ,(SELECT json_agg(row_to_json(d)) FROM (
                    SELECT  
                    Bug.tenantid
,tenant.businessname as _tenantName
,Bug.Bugid
,Bug.issueno
,Bug.project
,CAST(_Project.projectname AS VARCHAR) as project_master
,Bug.modules
,CAST(__Modules.project AS VARCHAR) as modules_master
,Bug.modulename
,Bug.issuetitle
,Bug.issuedescription
,Bug.issuescreenshort
,Bug.issuetype
,Bug.reportedby
,CAST(___users.username||' '||___users.userrole AS VARCHAR) as reportedby_master
,CAST(COALESCE(to_char(Bug.reporteddate,'dd/MM/yyyy'),'') AS Varchar) as reporteddate
,Bug.istriagged
,Bug.reviewstatus
,CAST(COALESCE(to_char(Bug.revieweddate,'dd/MM/yyyy'),'') AS Varchar) as revieweddate
,Bug.testerstatus
,Bug.testercomment
,Bug.results
,CAST(COALESCE(to_char(Bug.testingcloseddate,'dd/MM/yyyy'),'') AS Varchar) as testingcloseddate

                    ,
                (SELECT json_agg(J) FROM (SELECT   
				 Bug_applicationdetails.url as "Url"
,Bug_applicationdetails.applicationusername as "Application Username"
,Bug_applicationdetails.password as "Password"

		 	   FROM  Bug_applicationdetails 

			  WHERE Bug.Bugid =Bug_applicationdetails.Bugid
AND COALESCE(Bug_applicationdetails.isdeleted,false) = false 
) J)
			    as automaton_Bug_applicationdetails

                    ,Bug.createduser,Bug.createddate,Bug.modifieduser,Bug.modifieddate
                    FROM  Bug 
 LEFT OUTER JOIN tenant ON Bug.tenantid=tenant.tenantid
LEFT OUTER JOIN Project _Project ON Bug.project=_Project.Projectid
LEFT OUTER JOIN Modules __Modules ON Bug.modules=__Modules.Modulesid
LEFT OUTER JOIN users ___users ON Bug.reportedby=___users.usersid

                    WHERE (lvar_tenantid is null or COALESCE(cast(Bug.tenantid as varchar), '') = Any(lvar_tenantid)) AND Bug.isdeleted=false

                     AND ( ((pvar_searchterm is null) or COALESCE(tenant.businessname::varchar,'') ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Bug.issueno AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_Project.projectname AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(__Modules.project AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Bug.modulename AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Bug.issuetitle AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Bug.issuedescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Bug.issuescreenshort AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Bug.issuetype AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(___users.username||' '||___users.userrole AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Bug.reporteddate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Bug.istriagged AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Bug.reviewstatus AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Bug.revieweddate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Bug.testerstatus AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Bug.testercomment AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Bug.results AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Bug.testingcloseddate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
) 
                    ORDER BY 
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'issueno' THEN Bug.issueno::TEXT
WHEN 'issueno' THEN Bug.issueno::TEXT
WHEN 'project' THEN _Project.projectname::TEXT
WHEN 'modules' THEN __Modules.project::TEXT
WHEN 'modulename' THEN Bug.modulename::TEXT
WHEN 'issuetitle' THEN Bug.issuetitle::TEXT
WHEN 'issuedescription' THEN Bug.issuedescription::TEXT
WHEN 'issuedescription' THEN Bug.issuedescription::TEXT
WHEN 'issuescreenshort' THEN Bug.issuescreenshort::TEXT
WHEN 'issuescreenshort' THEN Bug.issuescreenshort::TEXT
WHEN 'issuetype' THEN Bug.issuetype::TEXT
WHEN 'reportedby' THEN ___users.username||' '||___users.userrole::TEXT
WHEN 'istriagged' THEN Bug.istriagged::TEXT
WHEN 'reviewstatus' THEN Bug.reviewstatus::TEXT
WHEN 'testerstatus' THEN Bug.testerstatus::TEXT
WHEN 'testercomment' THEN Bug.testercomment::TEXT
WHEN 'results' THEN Bug.results::TEXT
WHEN 'results' THEN Bug.results::TEXT
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC
,
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'reporteddate' THEN Bug.reporteddate
WHEN 'revieweddate' THEN Bug.revieweddate
WHEN 'testingcloseddate' THEN Bug.testingcloseddate
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC,
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'istriagged' THEN Bug.istriagged
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'issueno' THEN Bug.issueno::TEXT
WHEN 'issueno' THEN Bug.issueno::TEXT
WHEN 'project' THEN _Project.projectname::TEXT
WHEN 'modules' THEN __Modules.project::TEXT
WHEN 'modulename' THEN Bug.modulename::TEXT
WHEN 'issuetitle' THEN Bug.issuetitle::TEXT
WHEN 'issuedescription' THEN Bug.issuedescription::TEXT
WHEN 'issuedescription' THEN Bug.issuedescription::TEXT
WHEN 'issuescreenshort' THEN Bug.issuescreenshort::TEXT
WHEN 'issuescreenshort' THEN Bug.issuescreenshort::TEXT
WHEN 'issuetype' THEN Bug.issuetype::TEXT
WHEN 'reportedby' THEN ___users.username||' '||___users.userrole::TEXT
WHEN 'istriagged' THEN Bug.istriagged::TEXT
WHEN 'reviewstatus' THEN Bug.reviewstatus::TEXT
WHEN 'testerstatus' THEN Bug.testerstatus::TEXT
WHEN 'testercomment' THEN Bug.testercomment::TEXT
WHEN 'results' THEN Bug.results::TEXT
WHEN 'results' THEN Bug.results::TEXT
			
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END DESC
,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'reporteddate' THEN Bug.reporteddate
WHEN 'revieweddate' THEN Bug.revieweddate
WHEN 'testingcloseddate' THEN Bug.testingcloseddate
			
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END DESC
,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'istriagged' THEN Bug.istriagged
			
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

