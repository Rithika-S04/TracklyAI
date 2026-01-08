
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_RequirementSourceType"
              (
			  pvar_RequirementSourceTypeid Varchar
			  )
              RETURNS TABLE(
                "RequirementSourceTypeid" uuid
,sourcetype Varchar
,sourcetypedescription text
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:48:37*/
			  		 
              RETURN QUERY
			  SELECT  
				 RequirementSourceType.RequirementSourceTypeid
,RequirementSourceType.sourcetype
,RequirementSourceType.sourcetypedescription

				 ,RequirementSourceType.createduser,RequirementSourceType.createddate,RequirementSourceType.modifieduser,RequirementSourceType.modifieddate
                 
                 
				 
			  FROM  RequirementSourceType 

			  WHERE CAST(RequirementSourceType.RequirementSourceTypeid AS Varchar)=pvar_RequirementSourceTypeid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

