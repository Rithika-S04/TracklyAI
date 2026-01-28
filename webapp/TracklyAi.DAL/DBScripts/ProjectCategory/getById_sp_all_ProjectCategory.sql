
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_ProjectCategory"
              (
			  pvar_ProjectCategoryid Varchar
			  )
              RETURNS TABLE(
                "ProjectCategoryid" uuid
,projectcategory Varchar
,projectcategorydescription Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:00:08*/
			  		 
              RETURN QUERY
			  SELECT  
				 ProjectCategory.ProjectCategoryid
,ProjectCategory.projectcategory
,ProjectCategory.projectcategorydescription

				 ,ProjectCategory.createduser,ProjectCategory.createddate,ProjectCategory.modifieduser,ProjectCategory.modifieddate
                 
                 
				 
			  FROM  ProjectCategory 

			  WHERE CAST(ProjectCategory.ProjectCategoryid AS Varchar)=pvar_ProjectCategoryid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

