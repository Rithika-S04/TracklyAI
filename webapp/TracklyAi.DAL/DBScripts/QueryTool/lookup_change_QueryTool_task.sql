
								CREATE OR REPLACE FUNCTION  "lookup_change_QueryTool_task"(
								pvar_Taskid Varchar(50)=null
                                )
								RETURNS TABLE("Taskid" Varchar
,tasknumber Varchar
,taskdescription Varchar
) 
						 		AS $BODY$
								BEGIN
								/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:59:04*/
										
                                RETURN QUERY
								SELECT  
									CAST(Task.Taskid AS Varchar) as Taskid
,CAST(Task.tasknumber AS Varchar) as tasknumber
,CAST(Task.taskdescription AS Varchar) as taskdescription

								FROM Task
							   WHERE (CAST(Task.Taskid AS VARCHAR) = pvar_Taskid)
;
								
											
								END
                                $BODY$
                                LANGUAGE plpgsql;

