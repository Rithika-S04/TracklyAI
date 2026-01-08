
			  CREATE OR REPLACE FUNCTION  "Added_Task_Breakdown"
              (pvar_tenantid Varchar
,pvar_verifiedstatus Varchar(1024)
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
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:47:30*/
			  		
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
                    FROM  TaskBreakdown 
 LEFT OUTER JOIN tenant ON TaskBreakdown.tenantid=tenant.tenantid
LEFT OUTER JOIN Task _Task ON TaskBreakdown.taskdetails=_Task.Taskid
LEFT OUTER JOIN users __users ON TaskBreakdown.owner=__users.usersid

                    WHERE (lvar_tenantid is null or COALESCE(cast(TaskBreakdown.tenantid as varchar), '') = Any(lvar_tenantid)) AND TaskBreakdown.isdeleted=false
AND (pvar_verifiedstatus is null or pvar_verifiedstatus ='0' or LENGTH(CAST(pvar_verifiedstatus as Varchar))=0 or CAST(TaskBreakdown.verifiedstatus as VARCHAR)=pvar_verifiedstatus)
 AND COALESCE(TaskBreakdown.verifiedstatus,'') !='Revised'
 AND ( ((pvar_searchterm is null) or COALESCE(tenant.businessname::varchar,'') ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(TaskBreakdown.breakdownno AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_Task.tasknumber AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(TaskBreakdown.description AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(TaskBreakdown.attachment AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(__users.username||' '||__users.userrole AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(TaskBreakdown.status AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(TaskBreakdown.totalestimatedhour AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(TaskBreakdown.verifiedstatus AS VARCHAR) ilike pvar_searchterm)
))                   
                    ,'detail'
                    ,(SELECT json_agg(row_to_json(d)) FROM (
                    SELECT  
                    TaskBreakdown.tenantid
,tenant.businessname as _tenantName
,TaskBreakdown.TaskBreakdownid
,TaskBreakdown.breakdownno
,TaskBreakdown.taskdetails
,CAST(_Task.tasknumber AS VARCHAR) as taskdetails_master
,TaskBreakdown.description
,TaskBreakdown.attachment
,TaskBreakdown.owner
,CAST(__users.username||' '||__users.userrole AS VARCHAR) as owner_master
,TaskBreakdown.status
,TaskBreakdown.totalestimatedhour
,TaskBreakdown.verifiedstatus

                    ,
                (SELECT json_agg(J) FROM (SELECT   
				 TaskBreakdown_task.estimatedhoursforthetask as "Estimated hours for the task"

		 	   FROM  TaskBreakdown_task 

			  WHERE TaskBreakdown.TaskBreakdownid =TaskBreakdown_task.TaskBreakdownid
AND COALESCE(TaskBreakdown_task.isdeleted,false) = false 
) J)
			    as automaton_TaskBreakdown_task

                    ,TaskBreakdown.createduser,TaskBreakdown.createddate,TaskBreakdown.modifieduser,TaskBreakdown.modifieddate
                    FROM  TaskBreakdown 
 LEFT OUTER JOIN tenant ON TaskBreakdown.tenantid=tenant.tenantid
LEFT OUTER JOIN Task _Task ON TaskBreakdown.taskdetails=_Task.Taskid
LEFT OUTER JOIN users __users ON TaskBreakdown.owner=__users.usersid

                    WHERE (lvar_tenantid is null or COALESCE(cast(TaskBreakdown.tenantid as varchar), '') = Any(lvar_tenantid)) AND TaskBreakdown.isdeleted=false
AND (pvar_verifiedstatus is null or pvar_verifiedstatus ='0' or LENGTH(CAST(pvar_verifiedstatus as Varchar))=0 or CAST(TaskBreakdown.verifiedstatus as VARCHAR)=pvar_verifiedstatus)
 AND COALESCE(TaskBreakdown.verifiedstatus,'') !='Revised'

                     AND ( ((pvar_searchterm is null) or COALESCE(tenant.businessname::varchar,'') ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(TaskBreakdown.breakdownno AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_Task.tasknumber AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(TaskBreakdown.description AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(TaskBreakdown.attachment AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(__users.username||' '||__users.userrole AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(TaskBreakdown.status AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(TaskBreakdown.totalestimatedhour AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(TaskBreakdown.verifiedstatus AS VARCHAR) ilike pvar_searchterm)
) 
                    ORDER BY 
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'breakdownno' THEN TaskBreakdown.breakdownno::TEXT
WHEN 'breakdownno' THEN TaskBreakdown.breakdownno::TEXT
WHEN 'taskdetails' THEN _Task.tasknumber::TEXT
WHEN 'description' THEN TaskBreakdown.description::TEXT
WHEN 'description' THEN TaskBreakdown.description::TEXT
WHEN 'attachment' THEN TaskBreakdown.attachment::TEXT
WHEN 'attachment' THEN TaskBreakdown.attachment::TEXT
WHEN 'owner' THEN __users.username||' '||__users.userrole::TEXT
WHEN 'status' THEN TaskBreakdown.status::TEXT
WHEN 'totalestimatedhour' THEN TaskBreakdown.totalestimatedhour::TEXT
WHEN 'verifiedstatus' THEN TaskBreakdown.verifiedstatus::TEXT
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC
,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'breakdownno' THEN TaskBreakdown.breakdownno::TEXT
WHEN 'breakdownno' THEN TaskBreakdown.breakdownno::TEXT
WHEN 'taskdetails' THEN _Task.tasknumber::TEXT
WHEN 'description' THEN TaskBreakdown.description::TEXT
WHEN 'description' THEN TaskBreakdown.description::TEXT
WHEN 'attachment' THEN TaskBreakdown.attachment::TEXT
WHEN 'attachment' THEN TaskBreakdown.attachment::TEXT
WHEN 'owner' THEN __users.username||' '||__users.userrole::TEXT
WHEN 'status' THEN TaskBreakdown.status::TEXT
WHEN 'totalestimatedhour' THEN TaskBreakdown.totalestimatedhour::TEXT
WHEN 'verifiedstatus' THEN TaskBreakdown.verifiedstatus::TEXT
			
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

