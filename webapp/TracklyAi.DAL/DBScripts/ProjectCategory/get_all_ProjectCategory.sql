 
			  
			  CREATE OR REPLACE FUNCTION  "get_all_ProjectCategory"
              (
			  pvar_tenantid Varchar=null
              )
			  RETURNS TABLE(
                projectcategory Varchar
,projectcategorydescription Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                ,"ProjectCategoryid" uuid
               )
               AS $BODY$
               BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:00:08*/

			 
                RETURN QUERY
                SELECT 
                ProjectCategory.projectcategory
,ProjectCategory.projectcategorydescription

                ,ProjectCategory.createduser,ProjectCategory.createddate,ProjectCategory.modifieduser,ProjectCategory.modifieddate
                ,ProjectCategory.ProjectCategoryid
                FROM ProjectCategory
			    
                 WHERE ProjectCategory.isdeleted=false
                ;
			 

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

