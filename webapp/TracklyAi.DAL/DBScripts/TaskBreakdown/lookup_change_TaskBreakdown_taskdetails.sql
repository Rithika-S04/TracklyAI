
								CREATE OR REPLACE FUNCTION  "lookup_change_TaskBreakdown_taskdetails"(
								pvar_Taskid Varchar(50)=null
                                )
								RETURNS TABLE("Taskid" Varchar
,tasknumber Varchar
,description Varchar
,attachment Varchar
,owner Varchar
) 
						 		AS $BODY$
								BEGIN
								/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:00:19*/
										
                                RETURN QUERY
								SELECT  
									CAST(Task.Taskid AS Varchar) as Taskid
,CAST(Task.tasknumber AS Varchar) as tasknumber
,CAST(Task.description AS Varchar) as description
,CAST(Task.attachment AS Varchar) as attachment
,CAST(Task.owner AS Varchar) as owner

								FROM Task
							   WHERE (CAST(Task.Taskid AS VARCHAR) = pvar_Taskid)
;
								
											
								END
                                $BODY$
                                LANGUAGE plpgsql;

