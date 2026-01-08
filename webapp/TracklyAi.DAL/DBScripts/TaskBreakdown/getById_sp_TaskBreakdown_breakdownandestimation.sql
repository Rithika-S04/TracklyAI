CREATE OR REPLACE FUNCTION "getById_sp_TaskBreakdown_breakdownandestimation"(
												 pvar_TaskBreakdownid Varchar(50)
											 )
                                             RETURNS TABLE("TaskBreakdownid" uuid,"TaskBreakdown_breakdownandestimationid" uuid ,breakdown text
,estimatedhour text
,status text
)
											 AS $BODY$
											 BEGIN
											 
											 RETURN QUERY
											 SELECT 
											 TaskBreakdown.TaskBreakdownid
                                            ,TaskBreakdown_breakdownandestimation.TaskBreakdown_breakdownandestimationid 
											  
											 FROM TaskBreakdown
											 WHERE 
											 CAST(TaskBreakdown.TaskBreakdownid AS VARCHAR)=pvar_TaskBreakdownid;
											
											 END
                                             $BODY$
                                             LANGUAGE plpgsql;

