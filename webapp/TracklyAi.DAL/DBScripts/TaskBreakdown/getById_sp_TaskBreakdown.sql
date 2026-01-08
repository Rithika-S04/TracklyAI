 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_TaskBreakdown"
			  (
				  pvar_TaskBreakdownid Varchar
			  )
			  RETURNS TABLE(
                breakdownno Varchar
,taskdetails uuid
,description text
,attachment Varchar
,owner uuid
,status Varchar
,totalestimatedhour Varchar
,verifiedstatus Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,TaskBreakdownid uuid
                ,task JSON
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:47:30*/
               
              RETURN QUERY
			  SELECT 
				 TaskBreakdown.breakdownno
,TaskBreakdown.taskdetails
,TaskBreakdown.description
,TaskBreakdown.attachment
,TaskBreakdown.owner
,TaskBreakdown.status
,TaskBreakdown.totalestimatedhour
,TaskBreakdown.verifiedstatus

				 ,TaskBreakdown.createduser,TaskBreakdown.createddate,TaskBreakdown.modifieduser,TaskBreakdown.modifieddate
				 ,TaskBreakdown.tenantid
                 ,TaskBreakdown.TaskBreakdownid
                 ,(SELECT json_agg(J) FROM (
											 SELECT 
											 TaskBreakdown_task.TaskBreakdownid
                                             ,TaskBreakdown_task.TaskBreakdown_taskid   
											 ,TaskBreakdown_task.estimatedhoursforthetask
 
											 ,TaskBreakdown_task.TaskBreakdown_breakdownandestimation as breakdownandestimation 
											 FROM TaskBreakdown_task
											 WHERE 
											 TaskBreakdown_task.TaskBreakdownid=TaskBreakdown.TaskBreakdownid
                                             AND COALESCE(TaskBreakdown_task.isdeleted,false) = false 
                                             ORDER BY record_order ASC
											) J) as task
   
			  FROM TaskBreakdown
			  WHERE CAST(TaskBreakdown.TaskBreakdownid AS Varchar)=pvar_TaskBreakdownid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

