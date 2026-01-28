
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_ProjectType"
              (
			  pvar_ProjectTypeid Varchar
			  )
              RETURNS TABLE(
                "ProjectTypeid" uuid
,projecttype Varchar
,projecttypedescription Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:00:03*/
			  		 
              RETURN QUERY
			  SELECT  
				 ProjectType.ProjectTypeid
,ProjectType.projecttype
,ProjectType.projecttypedescription

				 ,ProjectType.createduser,ProjectType.createddate,ProjectType.modifieduser,ProjectType.modifieddate
                 
                 
				 
			  FROM  ProjectType 

			  WHERE CAST(ProjectType.ProjectTypeid AS Varchar)=pvar_ProjectTypeid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

