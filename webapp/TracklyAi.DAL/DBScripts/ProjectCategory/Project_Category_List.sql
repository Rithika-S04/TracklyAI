
			  CREATE OR REPLACE FUNCTION  "Project_Category_List"
              ()
			  RETURNS TABLE(ProjectCategoryid uuid
,projectcategory Varchar,projectcategorydescription Varchar,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
)
			  AS $BODY$
              
              
			  BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:47:20*/
			  		
              
                RETURN QUERY
				SELECT  
				ProjectCategory.ProjectCategoryid
,ProjectCategory.projectcategory
,ProjectCategory.projectcategorydescription

				
				,ProjectCategory.createduser,ProjectCategory.createddate,ProjectCategory.modifieduser,ProjectCategory.modifieddate
				FROM  ProjectCategory 

				WHERE ProjectCategory.isdeleted=false 

				 ORDER BY ProjectCategory.createddate DESC;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

