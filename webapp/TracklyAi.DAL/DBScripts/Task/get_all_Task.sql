 
			  
			  CREATE OR REPLACE FUNCTION  "get_all_Task"
              (
			  pvar_tenantid Varchar=null,
                pvar_searchterm character varying='',
                pvar_pagesize integer=50,
                pvar_pagenumber integer=0
         
              )
			 RETURNS TABLE(
                tasknumber Varchar
,project uuid
,projectdescription text
,projectmodule uuid
,moduledescription Varchar
,tasktype uuid
,taskname Varchar
,taskdescription text
,attachment Varchar
,owner uuid
,startdate date
,duedate date
,priority Varchar
,remindertype Varchar
,reminderwhen Varchar
,choosetime Varchar
,reminderdate Timestamp(3)
,notifyuser Varchar
,checklistcount int
,taskstatus Varchar
,linkedtask Varchar
,dependenttask Varchar
,dependencytype Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,"Taskid" uuid
                 
               )
               AS $BODY$
                declare lvar_tenantid varchar[];
                declare lstr_usersid varchar;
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

			    
                RETURN QUERY
			  SELECT 

				 Task.tasknumber
,Task.project
,Task.projectdescription
,Task.projectmodule
,Task.moduledescription
,Task.tasktype
,Task.taskname
,Task.taskdescription
,Task.attachment
,Task.owner
,Task.startdate
,Task.duedate
,Task.priority
,Task.remindertype
,Task.reminderwhen
,Task.choosetime
,Task.reminderdate
,Task.notifyuser
,Task.checklistcount
,Task.taskstatus
,Task.linkedtask
,Task.dependenttask
,Task.dependencytype

				 ,Task.createduser,Task.createddate,Task.modifieduser,Task.modifieddate
				,Task.tenantid 
                ,Task.Taskid
				 
			  FROM Task
			  WHERE
               (lvar_tenantid is null or COALESCE(cast(Task.tenantid as varchar),'') = Any(lvar_tenantid))
                 
			   AND Task.isdeleted=false
			  
		        AND (((pvar_searchterm is null) or COALESCE(Task.Taskid::varchar,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(Task.tasknumber,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(Task.projectdescription,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(Task.moduledescription,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(Task.taskname,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(Task.taskdescription,'') ilike pvar_searchterm)) 
                limit pvar_pagesize offset pvar_pagenumber * pvar_pagesize;
			 

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

