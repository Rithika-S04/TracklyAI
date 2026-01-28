 
			  
			  CREATE OR REPLACE FUNCTION  "get_all_ProjectType"
              (
			  pvar_tenantid Varchar=null
              )
			  RETURNS TABLE(
                projecttype Varchar
,projecttypedescription Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                ,"ProjectTypeid" uuid
               )
               AS $BODY$
               BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:00:03*/

			 
                RETURN QUERY
                SELECT 
                ProjectType.projecttype
,ProjectType.projecttypedescription

                ,ProjectType.createduser,ProjectType.createddate,ProjectType.modifieduser,ProjectType.modifieddate
                ,ProjectType.ProjectTypeid
                FROM ProjectType
			    
                 WHERE ProjectType.isdeleted=false
                ;
			 

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

