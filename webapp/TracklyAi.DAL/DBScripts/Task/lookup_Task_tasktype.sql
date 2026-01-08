
								CREATE OR REPLACE FUNCTION  "lookup_Task_tasktype"
								(
                                
                                
                                )
								RETURNS TABLE("TaskTypeid" Varchar
,tasktypename Varchar
) 
						 		AS $BODY$
                                
								BEGIN
								/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:45:38*/
							    
                                
                                RETURN QUERY        
								SELECT  
								CAST(TaskType.TaskTypeid AS Varchar) as TaskTypeid,CAST(TaskType.tasktypename AS Varchar) as tasktypename
								FROM TaskType
								 WHERE TaskType.isdeleted=false 

 ORDER BY TaskType.tasktypename ASC
                                ;
								
											
								END
                                $BODY$
                                LANGUAGE plpgsql;

