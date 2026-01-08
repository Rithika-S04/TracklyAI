 
			  
			  CREATE OR REPLACE FUNCTION  "get_all_RequirementSourceType"
              (
			  pvar_tenantid Varchar=null
              )
			  RETURNS TABLE(
                sourcetype Varchar
,sourcetypedescription text
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                ,"RequirementSourceTypeid" uuid
               )
               AS $BODY$
               BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:48:37*/

			 
                RETURN QUERY
                SELECT 
                RequirementSourceType.sourcetype
,RequirementSourceType.sourcetypedescription

                ,RequirementSourceType.createduser,RequirementSourceType.createddate,RequirementSourceType.modifieduser,RequirementSourceType.modifieddate
                ,RequirementSourceType.RequirementSourceTypeid
                FROM RequirementSourceType
			    
                 WHERE RequirementSourceType.isdeleted=false
                ;
			 

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

