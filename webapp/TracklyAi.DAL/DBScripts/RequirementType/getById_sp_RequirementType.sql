 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_RequirementType"
			  (
				  pvar_RequirementTypeid Varchar
			  )
			  RETURNS TABLE(
                requirementtype Varchar
,requirementtypedescription text
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                ,RequirementTypeid uuid
                
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:48:32*/
               
              RETURN QUERY
			  SELECT 
				 RequirementType.requirementtype
,RequirementType.requirementtypedescription

				 ,RequirementType.createduser,RequirementType.createddate,RequirementType.modifieduser,RequirementType.modifieddate
				 
                 ,RequirementType.RequirementTypeid
                    
			  FROM RequirementType
			  WHERE CAST(RequirementType.RequirementTypeid AS Varchar)=pvar_RequirementTypeid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

