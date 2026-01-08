 
			  
			  CREATE OR REPLACE FUNCTION  "get_all_TaskCategory"
              (
			  pvar_tenantid Varchar=null
              )
			  RETURNS TABLE(
                taskcategoryname Varchar
,taskcategorydescription Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                ,"TaskCategoryid" uuid
               )
               AS $BODY$
               BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:46:38*/

			 
                RETURN QUERY
                SELECT 
                TaskCategory.taskcategoryname
,TaskCategory.taskcategorydescription

                ,TaskCategory.createduser,TaskCategory.createddate,TaskCategory.modifieduser,TaskCategory.modifieddate
                ,TaskCategory.TaskCategoryid
                FROM TaskCategory
			    
                 WHERE TaskCategory.isdeleted=false
                ;
			 

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

