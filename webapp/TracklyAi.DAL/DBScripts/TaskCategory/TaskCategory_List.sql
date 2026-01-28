
			  CREATE OR REPLACE FUNCTION  "TaskCategory_List"
              ()
			  RETURNS TABLE(TaskCategoryid uuid
,taskcategoryname Varchar,taskcategorydescription Varchar,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
)
			  AS $BODY$
              
              
			  BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:59:23*/
			  		
              
                RETURN QUERY
				SELECT  
				TaskCategory.TaskCategoryid
,TaskCategory.taskcategoryname
,TaskCategory.taskcategorydescription

				
				,TaskCategory.createduser,TaskCategory.createddate,TaskCategory.modifieduser,TaskCategory.modifieddate
				FROM  TaskCategory 

				WHERE TaskCategory.isdeleted=false 

				 ORDER BY TaskCategory.createddate DESC;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

