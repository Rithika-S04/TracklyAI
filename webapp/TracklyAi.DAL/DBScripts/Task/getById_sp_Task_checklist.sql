CREATE OR REPLACE FUNCTION "getById_sp_Task_checklist"(
												 pvar_Taskid Varchar(50)
											 )
                                             RETURNS TABLE("Taskid" uuid,"Task_checklistid" uuid ,checkliststatus Boolean
,checklistitem Varchar
,assignedto uuid
)
											 AS $BODY$
											 BEGIN
											 
											 RETURN QUERY
											 SELECT 
											 Task_checklist.Taskid
                                             ,Task_checklist.Task_checklistid   
											 ,Task_checklist.checkliststatus
,Task_checklist.checklistitem
,Task_checklist.assignedto
 
											 
											 FROM Task_checklist
											 WHERE 
											 CAST(Task_checklist.Taskid AS VARCHAR)=pvar_Taskid
                                             AND COALESCE(Task_checklist.isdeleted,false) = false   
                                             ORDER BY record_order DESC;
											
											 END
                                             $BODY$
                                             LANGUAGE plpgsql;

