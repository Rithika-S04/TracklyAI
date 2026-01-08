 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_Modules"
			  (
				  pvar_Modulesid Varchar
			  )
			  RETURNS TABLE(
                project uuid
,modulename Varchar
,moduledescription Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,Modulesid uuid
                
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:45:26*/
               
              RETURN QUERY
			  SELECT 
				 Modules.project
,Modules.modulename
,Modules.moduledescription

				 ,Modules.createduser,Modules.createddate,Modules.modifieduser,Modules.modifieddate
				 ,Modules.tenantid
                 ,Modules.Modulesid
                    
			  FROM Modules
			  WHERE CAST(Modules.Modulesid AS Varchar)=pvar_Modulesid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

