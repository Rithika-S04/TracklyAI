CREATE OR REPLACE FUNCTION "getById_sp_TaskBreakdown_task"(
												 pvar_TaskBreakdownid Varchar(50)
											 )
                                             RETURNS TABLE("TaskBreakdownid" uuid,"TaskBreakdown_taskid" uuid ,estimatedhoursforthetask Varchar
,breakdownandestimation jsonb)
											 AS $BODY$
											 BEGIN
											 
											 RETURN QUERY
											 SELECT 
											 TaskBreakdown_task.TaskBreakdownid
                                             ,TaskBreakdown_task.TaskBreakdown_taskid   
											 ,TaskBreakdown_task.estimatedhoursforthetask
 
											 ,TaskBreakdown_task.TaskBreakdown_breakdownandestimation as breakdownandestimation
											 FROM TaskBreakdown_task
											 WHERE 
											 CAST(TaskBreakdown_task.TaskBreakdownid AS VARCHAR)=pvar_TaskBreakdownid
                                             AND COALESCE(TaskBreakdown_task.isdeleted,false) = false   
                                             ORDER BY record_order ASC;
											
											 END
                                             $BODY$
                                             LANGUAGE plpgsql;

