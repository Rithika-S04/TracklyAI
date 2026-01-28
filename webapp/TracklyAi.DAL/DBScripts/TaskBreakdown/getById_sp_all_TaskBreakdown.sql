
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_TaskBreakdown"
              (
			  pvar_TaskBreakdownid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"TaskBreakdownid" uuid
,breakdownno Varchar
,taskdetails Varchar
,description text
,attachment Varchar
,owner Varchar
,status Varchar
,totalestimatedhour Varchar
,verifiedstatus Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                ,"automaton_TaskBreakdown_task" json
                ,"automaton_TaskBreakdown_task_history" json
				,automaton_review_logs json
                ,automaton_review_logs_history json
				
			
                ,authorized_users text
                ,authorized_users_mobile text
                 ,verifieddate Timestamp(3)
                ,reviewcomments Varchar(1024)
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:00:19*/
			  		 
            RETURN QUERY
            SELECT  
            TaskBreakdown.tenantid
,tenant.businessname as _tenantname
,TaskBreakdown.TaskBreakdownid
,TaskBreakdown.breakdownno
,CAST(_Task.tasknumber AS VARCHAR) as taskdetails
,TaskBreakdown.description
,TaskBreakdown.attachment
,CAST(__users.username||' '||__users.userrole AS VARCHAR) as owner
,TaskBreakdown.status
,TaskBreakdown.totalestimatedhour
,TaskBreakdown.verifiedstatus

            ,TaskBreakdown.createduser,TaskBreakdown.createddate,TaskBreakdown.modifieduser,TaskBreakdown.modifieddate
            ,
						(SELECT json_agg(J) FROM (SELECT   
						TaskBreakdown_task.estimatedhoursforthetask as "Estimated hours for the task"

							,(SELECT json_agg(D) 
										FROM (
											SELECT 
											 (d->>'breakdown'::varchar) as "Breakdown"
,(d->>'estimatedhour'::varchar) as "Estimated Hours"
,(d->>'status'::varchar) as "Status"
	
											FROM 
											jsonb_array_elements(TaskBreakdown_task.TaskBreakdown_breakdownandestimation) AS d

										) D
									) AS breakdownandestimation
									 
						FROM  TaskBreakdown_task 

						WHERE TaskBreakdown.TaskBreakdownid =TaskBreakdown_task.TaskBreakdownid
AND COALESCE(TaskBreakdown_task.isdeleted,false) = false 
) J)
						as automaton_TaskBreakdown_task
		
            ,
                (
                SELECT json_agg(J) FROM (
                
                SELECT   
                TaskBreakdown_task.estimatedhoursforthetask as "Estimated hours for the task"

                ,coalesce(TaskBreakdown_task.action,'Added') as action
                 ,users.firstname as actionby
                 ,TaskBreakdown_task.action_date as actiondatewithtime	
                ,CAST(COALESCE(to_char(TaskBreakdown_task.action_date,'dd/MM/yyyy'),'') AS Varchar) as actiondate
                ,CAST(COALESCE(to_char(TaskBreakdown_task.action_date,'HH24:MI'),'') AS Varchar) as actiontime	
                ,users.profilepicture
    
                FROM  TaskBreakdown_task 
INNER JOIN users ON users.usersid=TaskBreakdown_task.action_by

                WHERE TaskBreakdown.TaskBreakdownid =TaskBreakdown_task.TaskBreakdownid

                UNION
                SELECT   
                TaskBreakdown_task_history.estimatedhoursforthetask as "Estimated hours for the task"

                 ,coalesce(TaskBreakdown_task_history.action,'Added') as action
                 ,users.firstname as actionby
                 ,TaskBreakdown_task_history.action_date as actiondatewithtime	
                ,CAST(COALESCE(to_char(TaskBreakdown_task_history.action_date,'dd/MM/yyyy'),'') AS Varchar) as actiondate
                ,CAST(COALESCE(to_char(TaskBreakdown_task_history.action_date,'HH24:MI'),'') AS Varchar) as actiontime	
                ,users.profilepicture
    
                FROM  TaskBreakdown_task_history 
INNER JOIN users ON users.usersid=TaskBreakdown_task_history.action_by

                WHERE TaskBreakdown.TaskBreakdownid =TaskBreakdown_task_history.TaskBreakdownid

                
                ) J)
			    as automaton_TaskBreakdown_task_audit

 ,(SELECT json_agg(J) FROM (
                    SELECT  
                    CAST(COALESCE(to_char(reviewlogsTaskBreakdown.createddate,'dd/MM/yyyy HH24:MI'),'') AS Varchar) as "Reviewed On"
                    ,users.firstname as "Reviewed By"
                    ,reviewlogsTaskBreakdown.verifiedstatus "Status" 
                    ,COALESCE(reviewlogsTaskBreakdown.reviewcomments,'-')  "Comments"
                    FROM reviewlogsTaskBreakdown
                    INNER JOIN users
                    ON reviewlogsTaskBreakdown.createduser=users.usersid
                    WHERE reviewlogsTaskBreakdown.TaskBreakdownid=TaskBreakdown.TaskBreakdownid
                    ORDER BY TaskBreakdown.breakdownno DESC
                    ) J)
                    as automaton_review_logs
                    ,(SELECT json_agg(J) FROM (
                    SELECT  
                    COALESCE(INTaskBreakdown.breakdownno,'-') as "Breakdown No"
                    ,CAST(COALESCE(to_char(reviewlogsTaskBreakdown.createddate,'dd/MM/yyyy HH24:MI'),'') AS Varchar) as "Reviewed On"
                    ,users.firstname as "Reviewed By"
                    ,reviewlogsTaskBreakdown.verifiedstatus "Status" 
                    ,COALESCE(reviewlogsTaskBreakdown.reviewcomments,'-')  "Comments"
                    ,reviewlogsTaskBreakdown.TaskBreakdownid as "TaskBreakdownid"
                    FROM reviewlogsTaskBreakdown
                    INNER JOIN users
                    ON reviewlogsTaskBreakdown.createduser=users.usersid

                    INNER JOIN TaskBreakdown INTaskBreakdown ON reviewlogsTaskBreakdown.TaskBreakdownid=INTaskBreakdown.TaskBreakdownid
                    WHERE  INTaskBreakdown.breakdownno
                    LIKE LEFT(TaskBreakdown.breakdownno, POSITION('/' IN TaskBreakdown.breakdownno || '/') - 1) ||'%'
 
                    ORDER BY INTaskBreakdown.breakdownno DESC
                    ) J)
                    as automaton_review_logs_history
			
            ,(SELECT STRING_AGG(u.emailid, ', ') AS authorized_users
            FROM users u
            JOIN RoleAuthorization ra ON (
            u.userrole = ANY(string_to_array(ra.viewactionroles, ',')) -- Split the authorizedroles column by commas
            )
            WHERE ra.actionname = 'CheckerView' and controllername='TaskBreakdown') as authorized_users 
            ,(SELECT STRING_AGG(u.mobilenumber, ', ') AS authorized_users_mobile
            FROM users u
            JOIN RoleAuthorization ra ON (
            u.userrole = ANY(string_to_array(ra.viewactionroles, ',')) -- Split the authorizedroles column by commas
            AND u.isdeleted=false
            )
            WHERE ra.actionname = 'CheckerView' and controllername='TaskBreakdown') as authorized_users_mobile 
            ,TaskBreakdown.verifieddate
            ,TaskBreakdown.reviewcomments
            FROM  TaskBreakdown 
 LEFT OUTER JOIN tenant ON TaskBreakdown.tenantid=tenant.tenantid
LEFT OUTER JOIN Task _Task ON TaskBreakdown.taskdetails=_Task.Taskid
LEFT OUTER JOIN users __users ON TaskBreakdown.owner=__users.usersid

            WHERE CAST(TaskBreakdown.TaskBreakdownid AS Varchar)=pvar_TaskBreakdownid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

