
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_TaskCategory"
              (
			  pvar_TaskCategoryid Varchar
			  )
              RETURNS TABLE(
                "TaskCategoryid" uuid
,taskcategoryname Varchar
,taskcategorydescription Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:46:38*/
			  		 
              RETURN QUERY
			  SELECT  
				 TaskCategory.TaskCategoryid
,TaskCategory.taskcategoryname
,TaskCategory.taskcategorydescription

				 ,TaskCategory.createduser,TaskCategory.createddate,TaskCategory.modifieduser,TaskCategory.modifieddate
                 
                 
				 
			  FROM  TaskCategory 

			  WHERE CAST(TaskCategory.TaskCategoryid AS Varchar)=pvar_TaskCategoryid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

