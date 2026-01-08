
			  CREATE OR REPLACE FUNCTION  "Task_List"
              (pvar_tenantid Varchar
,pvar_project Varchar(1024)
,pvar_projectmodule Varchar(1024)
,pvar_startdate_automatonfrom Varchar(1024)
,pvar_startdate_automatonto Varchar(1024)
,pvar_duedate_automatonfrom Varchar(1024)
,pvar_duedate_automatonto Varchar(1024)
,pvar_priority Varchar(1024)
,pvar_taskstatus Varchar(1024)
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
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:45:39*/
			  		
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
                    FROM  Task 
 LEFT OUTER JOIN tenant ON Task.tenantid=tenant.tenantid
LEFT OUTER JOIN Project _Project ON Task.project=_Project.Projectid
LEFT OUTER JOIN Modules __Modules ON Task.projectmodule=__Modules.Modulesid
LEFT OUTER JOIN TaskType ___TaskType ON Task.tasktype=___TaskType.TaskTypeid
LEFT OUTER JOIN users ____users ON Task.owner=____users.usersid

                    WHERE (lvar_tenantid is null or COALESCE(cast(Task.tenantid as varchar), '') = Any(lvar_tenantid)) AND Task.isdeleted=false
AND (pvar_project is null or pvar_project ='0' or LENGTH(CAST(pvar_project as Varchar))=0 or CAST(Task.project as VARCHAR)=pvar_project)
AND (pvar_projectmodule is null or pvar_projectmodule ='0' or LENGTH(CAST(pvar_projectmodule as Varchar))=0 or CAST(Task.projectmodule as VARCHAR)=pvar_projectmodule)
 AND(pvar_startdate_automatonfrom IS NULL OR pvar_startdate_automatonfrom = '' OR Task.startdate >= CAST(pvar_startdate_automatonfrom AS TIMESTAMP(3))) 
                                AND (pvar_startdate_automatonto IS NULL OR pvar_startdate_automatonto = '' OR Task.startdate <= CAST(pvar_startdate_automatonto AS TIMESTAMP(3)))
 AND(pvar_duedate_automatonfrom IS NULL OR pvar_duedate_automatonfrom = '' OR Task.duedate >= CAST(pvar_duedate_automatonfrom AS TIMESTAMP(3))) 
                                AND (pvar_duedate_automatonto IS NULL OR pvar_duedate_automatonto = '' OR Task.duedate <= CAST(pvar_duedate_automatonto AS TIMESTAMP(3)))
AND (pvar_priority is null or pvar_priority ='0' or LENGTH(CAST(pvar_priority as Varchar))=0 or CAST(Task.priority as VARCHAR)=pvar_priority)
AND (pvar_taskstatus is null or pvar_taskstatus ='0' or LENGTH(CAST(pvar_taskstatus as Varchar))=0 or CAST(Task.taskstatus as VARCHAR)=pvar_taskstatus)
 AND ( ((pvar_searchterm is null) or COALESCE(tenant.businessname::varchar,'') ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Task.tasknumber AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_Project.projectname AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Task.projectdescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(__Modules.modulename AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Task.moduledescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(___TaskType.tasktypename AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Task.taskname AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Task.taskdescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Task.attachment AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(____users.username||' '||____users.userrole AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Task.startdate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Task.duedate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Task.priority AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Task.remindertype AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Task.reminderwhen AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Task.choosetime AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Task.reminderdate,'dd/MM/yyyy HH24:MI'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Task.notifyuser AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Task.checklistcount AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Task.taskstatus AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Task.linkedtask AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Task.dependenttask AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Task.dependencytype AS VARCHAR) ilike pvar_searchterm)
))                   
                    ,'detail'
                    ,(SELECT json_agg(row_to_json(d)) FROM (
                    SELECT  
                    Task.tenantid
,tenant.businessname as _tenantName
,Task.Taskid
,Task.tasknumber
,Task.project
,CAST(_Project.projectname AS VARCHAR) as project_master
,Task.projectdescription
,Task.projectmodule
,CAST(__Modules.modulename AS VARCHAR) as projectmodule_master
,Task.moduledescription
,Task.tasktype
,CAST(___TaskType.tasktypename AS VARCHAR) as tasktype_master
,Task.taskname
,Task.taskdescription
,Task.attachment
,Task.owner
,CAST(____users.username||' '||____users.userrole AS VARCHAR) as owner_master
,CAST(COALESCE(to_char(Task.startdate,'dd/MM/yyyy'),'') AS Varchar) as startdate
,CAST(COALESCE(to_char(Task.duedate,'dd/MM/yyyy'),'') AS Varchar) as duedate
,Task.priority
,Task.remindertype
,Task.reminderwhen
,Task.choosetime
,CAST(COALESCE(to_char(Task.reminderdate,'dd/MM/yyyy HH24:MI'),'') AS Varchar) as reminderdate
,Task.notifyuser
,Task.checklistcount
,Task.taskstatus
,Task.linkedtask
,Task.dependenttask
,Task.dependencytype

                    ,
                (SELECT json_agg(J) FROM (SELECT   
				 CAST(_Bug.issueno AS VARCHAR) as "Bug"
,Task_bugdetails.issuetitle as "Issue Title"
,CAST(__Modules.project AS VARCHAR) as "Module"
,Task_bugdetails.issuedescription as "Issue Description"
,Task_bugdetails.issuescreenshort as "Issue Screenshort"
,Task_bugdetails.issuetype as "Issue Type"
,CAST(___users.username||' '||___users.userrole AS VARCHAR) as "Reported By"
,Task_bugdetails.istriagged as "Is Triagged"
,Task_bugdetails.reviewstatus as "Review Status"

		 	   FROM  Task_bugdetails 
LEFT OUTER JOIN Bug _Bug ON Task_bugdetails.bug=_Bug.Bugid
LEFT OUTER JOIN Modules __Modules ON Task_bugdetails.modules=__Modules.Modulesid
LEFT OUTER JOIN users ___users ON Task_bugdetails.reportedby=___users.usersid

			  WHERE Task.Taskid =Task_bugdetails.Taskid
AND COALESCE(Task_bugdetails.isdeleted,false) = false 
) J)
			    as automaton_Task_bugdetails
,
                (SELECT json_agg(J) FROM (SELECT   
				 CAST(_SupportRequest.supportno AS VARCHAR) as "Support"
,Task_supportdetails.supporttitle as "Support Title"
,CAST(__Project.projectname AS VARCHAR) as "Project"
,Task_supportdetails.supportdescription as "Support Description"
,Task_supportdetails.attachement as "Attachements"
,Task_supportdetails.severity as "Severity "
,to_char(Task_supportdetails.raiseddate, 'dd/MM/yyyy') as "Raised Date"

		 	   FROM  Task_supportdetails 
LEFT OUTER JOIN SupportRequest _SupportRequest ON Task_supportdetails.support=_SupportRequest.SupportRequestid
LEFT OUTER JOIN Project __Project ON Task_supportdetails.project=__Project.Projectid

			  WHERE Task.Taskid =Task_supportdetails.Taskid
AND COALESCE(Task_supportdetails.isdeleted,false) = false 
) J)
			    as automaton_Task_supportdetails
,
                (SELECT json_agg(J) FROM (SELECT   
				 Task_checklist.checkliststatus as "Check List Status"
,Task_checklist.checklistitem as "Check List Item"
,CAST(_users.username||' '||_users.userrole AS VARCHAR) as "Assigned To"

		 	   FROM  Task_checklist 
LEFT OUTER JOIN users _users ON Task_checklist.assignedto=_users.usersid

			  WHERE Task.Taskid =Task_checklist.Taskid
AND COALESCE(Task_checklist.isdeleted,false) = false 
) J)
			    as automaton_Task_checklist

                    ,Task.createduser,Task.createddate,Task.modifieduser,Task.modifieddate
                    FROM  Task 
 LEFT OUTER JOIN tenant ON Task.tenantid=tenant.tenantid
LEFT OUTER JOIN Project _Project ON Task.project=_Project.Projectid
LEFT OUTER JOIN Modules __Modules ON Task.projectmodule=__Modules.Modulesid
LEFT OUTER JOIN TaskType ___TaskType ON Task.tasktype=___TaskType.TaskTypeid
LEFT OUTER JOIN users ____users ON Task.owner=____users.usersid

                    WHERE (lvar_tenantid is null or COALESCE(cast(Task.tenantid as varchar), '') = Any(lvar_tenantid)) AND Task.isdeleted=false
AND (pvar_project is null or pvar_project ='0' or LENGTH(CAST(pvar_project as Varchar))=0 or CAST(Task.project as VARCHAR)=pvar_project)
AND (pvar_projectmodule is null or pvar_projectmodule ='0' or LENGTH(CAST(pvar_projectmodule as Varchar))=0 or CAST(Task.projectmodule as VARCHAR)=pvar_projectmodule)
 AND(pvar_startdate_automatonfrom IS NULL OR pvar_startdate_automatonfrom = '' OR Task.startdate >= CAST(pvar_startdate_automatonfrom AS TIMESTAMP(3))) 
                                AND (pvar_startdate_automatonto IS NULL OR pvar_startdate_automatonto = '' OR Task.startdate <= CAST(pvar_startdate_automatonto AS TIMESTAMP(3)))
 AND(pvar_duedate_automatonfrom IS NULL OR pvar_duedate_automatonfrom = '' OR Task.duedate >= CAST(pvar_duedate_automatonfrom AS TIMESTAMP(3))) 
                                AND (pvar_duedate_automatonto IS NULL OR pvar_duedate_automatonto = '' OR Task.duedate <= CAST(pvar_duedate_automatonto AS TIMESTAMP(3)))
AND (pvar_priority is null or pvar_priority ='0' or LENGTH(CAST(pvar_priority as Varchar))=0 or CAST(Task.priority as VARCHAR)=pvar_priority)
AND (pvar_taskstatus is null or pvar_taskstatus ='0' or LENGTH(CAST(pvar_taskstatus as Varchar))=0 or CAST(Task.taskstatus as VARCHAR)=pvar_taskstatus)

                     AND ( ((pvar_searchterm is null) or COALESCE(tenant.businessname::varchar,'') ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Task.tasknumber AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_Project.projectname AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Task.projectdescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(__Modules.modulename AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Task.moduledescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(___TaskType.tasktypename AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Task.taskname AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Task.taskdescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Task.attachment AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(____users.username||' '||____users.userrole AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Task.startdate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Task.duedate,'dd/MM/yyyy'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Task.priority AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Task.remindertype AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Task.reminderwhen AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Task.choosetime AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Task.reminderdate,'dd/MM/yyyy HH24:MI'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Task.notifyuser AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Task.checklistcount AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Task.taskstatus AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Task.linkedtask AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Task.dependenttask AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Task.dependencytype AS VARCHAR) ilike pvar_searchterm)
) 
                    ORDER BY 
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'tasknumber' THEN Task.tasknumber::TEXT
WHEN 'tasknumber' THEN Task.tasknumber::TEXT
WHEN 'project' THEN _Project.projectname::TEXT
WHEN 'projectdescription' THEN Task.projectdescription::TEXT
WHEN 'projectdescription' THEN Task.projectdescription::TEXT
WHEN 'projectmodule' THEN __Modules.modulename::TEXT
WHEN 'moduledescription' THEN Task.moduledescription::TEXT
WHEN 'tasktype' THEN ___TaskType.tasktypename::TEXT
WHEN 'taskname' THEN Task.taskname::TEXT
WHEN 'taskdescription' THEN Task.taskdescription::TEXT
WHEN 'taskdescription' THEN Task.taskdescription::TEXT
WHEN 'attachment' THEN Task.attachment::TEXT
WHEN 'attachment' THEN Task.attachment::TEXT
WHEN 'owner' THEN ____users.username||' '||____users.userrole::TEXT
WHEN 'priority' THEN Task.priority::TEXT
WHEN 'remindertype' THEN Task.remindertype::TEXT
WHEN 'reminderwhen' THEN Task.reminderwhen::TEXT
WHEN 'choosetime' THEN Task.choosetime::TEXT
WHEN 'choosetime' THEN Task.choosetime::TEXT
WHEN 'notifyuser' THEN Task.notifyuser::TEXT
WHEN 'notifyuser' THEN Task.notifyuser::TEXT
WHEN 'checklistcount' THEN Task.checklistcount::TEXT
WHEN 'taskstatus' THEN Task.taskstatus::TEXT
WHEN 'linkedtask' THEN Task.linkedtask::TEXT
WHEN 'linkedtask' THEN Task.linkedtask::TEXT
WHEN 'dependenttask' THEN Task.dependenttask::TEXT
WHEN 'dependenttask' THEN Task.dependenttask::TEXT
WHEN 'dependencytype' THEN Task.dependencytype::TEXT
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC
,
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'startdate' THEN Task.startdate
WHEN 'duedate' THEN Task.duedate
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC,
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'reminderdate' THEN Task.reminderdate
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC,
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'checklistcount' THEN Task.checklistcount::NUMERIC
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'tasknumber' THEN Task.tasknumber::TEXT
WHEN 'tasknumber' THEN Task.tasknumber::TEXT
WHEN 'project' THEN _Project.projectname::TEXT
WHEN 'projectdescription' THEN Task.projectdescription::TEXT
WHEN 'projectdescription' THEN Task.projectdescription::TEXT
WHEN 'projectmodule' THEN __Modules.modulename::TEXT
WHEN 'moduledescription' THEN Task.moduledescription::TEXT
WHEN 'tasktype' THEN ___TaskType.tasktypename::TEXT
WHEN 'taskname' THEN Task.taskname::TEXT
WHEN 'taskdescription' THEN Task.taskdescription::TEXT
WHEN 'taskdescription' THEN Task.taskdescription::TEXT
WHEN 'attachment' THEN Task.attachment::TEXT
WHEN 'attachment' THEN Task.attachment::TEXT
WHEN 'owner' THEN ____users.username||' '||____users.userrole::TEXT
WHEN 'priority' THEN Task.priority::TEXT
WHEN 'remindertype' THEN Task.remindertype::TEXT
WHEN 'reminderwhen' THEN Task.reminderwhen::TEXT
WHEN 'choosetime' THEN Task.choosetime::TEXT
WHEN 'choosetime' THEN Task.choosetime::TEXT
WHEN 'notifyuser' THEN Task.notifyuser::TEXT
WHEN 'notifyuser' THEN Task.notifyuser::TEXT
WHEN 'checklistcount' THEN Task.checklistcount::TEXT
WHEN 'taskstatus' THEN Task.taskstatus::TEXT
WHEN 'linkedtask' THEN Task.linkedtask::TEXT
WHEN 'linkedtask' THEN Task.linkedtask::TEXT
WHEN 'dependenttask' THEN Task.dependenttask::TEXT
WHEN 'dependenttask' THEN Task.dependenttask::TEXT
WHEN 'dependencytype' THEN Task.dependencytype::TEXT
			
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END DESC
,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'startdate' THEN Task.startdate
WHEN 'duedate' THEN Task.duedate
			
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END DESC
,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'reminderdate' THEN Task.reminderdate
			
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END DESC
,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'checklistcount' THEN Task.checklistcount::NUMERIC
			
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

