
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_Task"
              (
			  pvar_Taskid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"Taskid" uuid
,tasknumber Varchar
,project Varchar
,projectdescription text
,projectmodule Varchar
,moduledescription Varchar
,tasktype Varchar
,taskname Varchar
,taskdescription text
,attachment Varchar
,owner Varchar
,startdate Varchar
,duedate Varchar
,priority Varchar
,remindertype Varchar
,reminderwhen Varchar
,choosetime Varchar
,reminderdate Varchar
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

                ,"automaton_Task_bugdetails" json,"automaton_Task_supportdetails" json,"automaton_Task_checklist" json
                ,"automaton_Task_bugdetails_history" json,"automaton_Task_supportdetails_history" json,"automaton_Task_checklist_history" json
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:45:39*/
			  		 
              RETURN QUERY
			  SELECT  
				 Task.tenantid
,tenant.businessname as _tenantname
,Task.Taskid
,Task.tasknumber
,CAST(_Project.projectname AS VARCHAR) as project
,Task.projectdescription
,CAST(__Modules.modulename AS VARCHAR) as projectmodule
,Task.moduledescription
,CAST(___TaskType.tasktypename AS VARCHAR) as tasktype
,Task.taskname
,Task.taskdescription
,Task.attachment
,CAST(____users.username||' '||____users.userrole AS VARCHAR) as owner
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

				 ,Task.createduser,Task.createddate,Task.modifieduser,Task.modifieddate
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

                 ,
                (
                SELECT json_agg(J) FROM (
                
                SELECT   
                CAST(_Bug.issueno AS VARCHAR) as "Bug"
,Task_bugdetails.issuetitle as "Issue Title"
,CAST(__Modules.project AS VARCHAR) as "Module"
,Task_bugdetails.issuedescription as "Issue Description"
,Task_bugdetails.issuescreenshort as "Issue Screenshort"
,Task_bugdetails.issuetype as "Issue Type"
,CAST(___users.username||' '||___users.userrole AS VARCHAR) as "Reported By"
,Task_bugdetails.istriagged as "Is Triagged"
,Task_bugdetails.reviewstatus as "Review Status"

                ,coalesce(Task_bugdetails.action,'Added') as action
                 ,users.firstname as actionby
                 ,Task_bugdetails.action_date as actiondatewithtime	
                ,CAST(COALESCE(to_char(Task_bugdetails.action_date,'dd/MM/yyyy'),'') AS Varchar) as actiondate
                ,CAST(COALESCE(to_char(Task_bugdetails.action_date,'HH24:MI'),'') AS Varchar) as actiontime	
                ,users.profilepicture
    
                FROM  Task_bugdetails 
LEFT OUTER JOIN Bug _Bug ON Task_bugdetails.bug=_Bug.Bugid
LEFT OUTER JOIN Modules __Modules ON Task_bugdetails.modules=__Modules.Modulesid
LEFT OUTER JOIN users ___users ON Task_bugdetails.reportedby=___users.usersid
INNER JOIN users ON users.usersid=Task_bugdetails.action_by

                WHERE Task.Taskid =Task_bugdetails.Taskid

                UNION
                SELECT   
                CAST(_Bug.issueno AS VARCHAR) as "Bug"
,Task_bugdetails_history.issuetitle as "Issue Title"
,CAST(__Modules.project AS VARCHAR) as "Module"
,Task_bugdetails_history.issuedescription as "Issue Description"
,Task_bugdetails_history.issuescreenshort as "Issue Screenshort"
,Task_bugdetails_history.issuetype as "Issue Type"
,CAST(___users.username||' '||___users.userrole AS VARCHAR) as "Reported By"
,Task_bugdetails_history.istriagged as "Is Triagged"
,Task_bugdetails_history.reviewstatus as "Review Status"

                 ,coalesce(Task_bugdetails_history.action,'Added') as action
                 ,users.firstname as actionby
                 ,Task_bugdetails_history.action_date as actiondatewithtime	
                ,CAST(COALESCE(to_char(Task_bugdetails_history.action_date,'dd/MM/yyyy'),'') AS Varchar) as actiondate
                ,CAST(COALESCE(to_char(Task_bugdetails_history.action_date,'HH24:MI'),'') AS Varchar) as actiontime	
                ,users.profilepicture
    
                FROM  Task_bugdetails_history 
LEFT OUTER JOIN Bug _Bug ON Task_bugdetails_history.bug=_Bug.Bugid
LEFT OUTER JOIN Modules __Modules ON Task_bugdetails_history.modules=__Modules.Modulesid
LEFT OUTER JOIN users ___users ON Task_bugdetails_history.reportedby=___users.usersid
INNER JOIN users ON users.usersid=Task_bugdetails_history.action_by

                WHERE Task.Taskid =Task_bugdetails_history.Taskid

                
                ) J)
			    as automaton_Task_bugdetails_audit
,
                (
                SELECT json_agg(J) FROM (
                
                SELECT   
                CAST(_SupportRequest.supportno AS VARCHAR) as "Support"
,Task_supportdetails.supporttitle as "Support Title"
,CAST(__Project.projectname AS VARCHAR) as "Project"
,Task_supportdetails.supportdescription as "Support Description"
,Task_supportdetails.attachement as "Attachements"
,Task_supportdetails.severity as "Severity "
,to_char(Task_supportdetails.raiseddate, 'dd/MM/yyyy') as "Raised Date"

                ,coalesce(Task_supportdetails.action,'Added') as action
                 ,users.firstname as actionby
                 ,Task_supportdetails.action_date as actiondatewithtime	
                ,CAST(COALESCE(to_char(Task_supportdetails.action_date,'dd/MM/yyyy'),'') AS Varchar) as actiondate
                ,CAST(COALESCE(to_char(Task_supportdetails.action_date,'HH24:MI'),'') AS Varchar) as actiontime	
                ,users.profilepicture
    
                FROM  Task_supportdetails 
LEFT OUTER JOIN SupportRequest _SupportRequest ON Task_supportdetails.support=_SupportRequest.SupportRequestid
LEFT OUTER JOIN Project __Project ON Task_supportdetails.project=__Project.Projectid
INNER JOIN users ON users.usersid=Task_supportdetails.action_by

                WHERE Task.Taskid =Task_supportdetails.Taskid

                UNION
                SELECT   
                CAST(_SupportRequest.supportno AS VARCHAR) as "Support"
,Task_supportdetails_history.supporttitle as "Support Title"
,CAST(__Project.projectname AS VARCHAR) as "Project"
,Task_supportdetails_history.supportdescription as "Support Description"
,Task_supportdetails_history.attachement as "Attachements"
,Task_supportdetails_history.severity as "Severity "
,to_char(Task_supportdetails_history.raiseddate, 'dd/MM/yyyy') as "Raised Date"

                 ,coalesce(Task_supportdetails_history.action,'Added') as action
                 ,users.firstname as actionby
                 ,Task_supportdetails_history.action_date as actiondatewithtime	
                ,CAST(COALESCE(to_char(Task_supportdetails_history.action_date,'dd/MM/yyyy'),'') AS Varchar) as actiondate
                ,CAST(COALESCE(to_char(Task_supportdetails_history.action_date,'HH24:MI'),'') AS Varchar) as actiontime	
                ,users.profilepicture
    
                FROM  Task_supportdetails_history 
LEFT OUTER JOIN SupportRequest _SupportRequest ON Task_supportdetails_history.support=_SupportRequest.SupportRequestid
LEFT OUTER JOIN Project __Project ON Task_supportdetails_history.project=__Project.Projectid
INNER JOIN users ON users.usersid=Task_supportdetails_history.action_by

                WHERE Task.Taskid =Task_supportdetails_history.Taskid

                
                ) J)
			    as automaton_Task_supportdetails_audit
,
                (
                SELECT json_agg(J) FROM (
                
                SELECT   
                Task_checklist.checkliststatus as "Check List Status"
,Task_checklist.checklistitem as "Check List Item"
,CAST(_users.username||' '||_users.userrole AS VARCHAR) as "Assigned To"

                ,coalesce(Task_checklist.action,'Added') as action
                 ,users.firstname as actionby
                 ,Task_checklist.action_date as actiondatewithtime	
                ,CAST(COALESCE(to_char(Task_checklist.action_date,'dd/MM/yyyy'),'') AS Varchar) as actiondate
                ,CAST(COALESCE(to_char(Task_checklist.action_date,'HH24:MI'),'') AS Varchar) as actiontime	
                ,users.profilepicture
    
                FROM  Task_checklist 
LEFT OUTER JOIN users _users ON Task_checklist.assignedto=_users.usersid
INNER JOIN users ON users.usersid=Task_checklist.action_by

                WHERE Task.Taskid =Task_checklist.Taskid

                UNION
                SELECT   
                Task_checklist_history.checkliststatus as "Check List Status"
,Task_checklist_history.checklistitem as "Check List Item"
,CAST(_users.username||' '||_users.userrole AS VARCHAR) as "Assigned To"

                 ,coalesce(Task_checklist_history.action,'Added') as action
                 ,users.firstname as actionby
                 ,Task_checklist_history.action_date as actiondatewithtime	
                ,CAST(COALESCE(to_char(Task_checklist_history.action_date,'dd/MM/yyyy'),'') AS Varchar) as actiondate
                ,CAST(COALESCE(to_char(Task_checklist_history.action_date,'HH24:MI'),'') AS Varchar) as actiontime	
                ,users.profilepicture
    
                FROM  Task_checklist_history 
LEFT OUTER JOIN users _users ON Task_checklist_history.assignedto=_users.usersid
INNER JOIN users ON users.usersid=Task_checklist_history.action_by

                WHERE Task.Taskid =Task_checklist_history.Taskid

                
                ) J)
			    as automaton_Task_checklist_audit

				 
			  FROM  Task 
 LEFT OUTER JOIN tenant ON Task.tenantid=tenant.tenantid
LEFT OUTER JOIN Project _Project ON Task.project=_Project.Projectid
LEFT OUTER JOIN Modules __Modules ON Task.projectmodule=__Modules.Modulesid
LEFT OUTER JOIN TaskType ___TaskType ON Task.tasktype=___TaskType.TaskTypeid
LEFT OUTER JOIN users ____users ON Task.owner=____users.usersid

			  WHERE CAST(Task.Taskid AS Varchar)=pvar_Taskid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

