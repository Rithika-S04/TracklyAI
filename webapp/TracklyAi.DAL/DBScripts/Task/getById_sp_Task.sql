 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_Task"
			  (
				  pvar_Taskid Varchar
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

                ,Taskid uuid
                ,bugdetails JSON,supportdetails JSON,checklist JSON
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:45:39*/
               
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
                 ,(SELECT json_agg(J) FROM (
											 SELECT 
											 Task_bugdetails.Taskid
                                             ,Task_bugdetails.Task_bugdetailsid   
											 ,Task_bugdetails.bug
,Task_bugdetails.issuetitle
,Task_bugdetails.modules
,Task_bugdetails.issuedescription
,Task_bugdetails.issuescreenshort
,Task_bugdetails.issuetype
,Task_bugdetails.reportedby
,Task_bugdetails.istriagged
,Task_bugdetails.reviewstatus
 
											  
											 FROM Task_bugdetails
											 WHERE 
											 Task_bugdetails.Taskid=Task.Taskid
                                             AND COALESCE(Task_bugdetails.isdeleted,false) = false 
                                             ORDER BY record_order DESC
											) J) as bugdetails
,(SELECT json_agg(J) FROM (
											 SELECT 
											 Task_supportdetails.Taskid
                                             ,Task_supportdetails.Task_supportdetailsid   
											 ,Task_supportdetails.support
,Task_supportdetails.supporttitle
,Task_supportdetails.project
,Task_supportdetails.supportdescription
,Task_supportdetails.attachement
,Task_supportdetails.severity
,Task_supportdetails.raiseddate
 
											  
											 FROM Task_supportdetails
											 WHERE 
											 Task_supportdetails.Taskid=Task.Taskid
                                             AND COALESCE(Task_supportdetails.isdeleted,false) = false 
                                             ORDER BY record_order DESC
											) J) as supportdetails
,(SELECT json_agg(J) FROM (
											 SELECT 
											 Task_checklist.Taskid
                                             ,Task_checklist.Task_checklistid   
											 ,Task_checklist.checkliststatus
,Task_checklist.checklistitem
,Task_checklist.assignedto
 
											  
											 FROM Task_checklist
											 WHERE 
											 Task_checklist.Taskid=Task.Taskid
                                             AND COALESCE(Task_checklist.isdeleted,false) = false 
                                             ORDER BY record_order DESC
											) J) as checklist
   
			  FROM Task
			  WHERE CAST(Task.Taskid AS Varchar)=pvar_Taskid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

