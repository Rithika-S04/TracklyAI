 
			  
			  CREATE OR REPLACE FUNCTION  "get_all_StateInfo"
              (
			  pvar_tenantid Varchar=null
              )
			  RETURNS TABLE(
                country uuid
,statename Varchar
,statecode Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                ,"StateInfoid" uuid
               )
               AS $BODY$
               BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:46:48*/

			 
                RETURN QUERY
                SELECT 
                StateInfo.country
,StateInfo.statename
,StateInfo.statecode

                ,StateInfo.createduser,StateInfo.createddate,StateInfo.modifieduser,StateInfo.modifieddate
                ,StateInfo.StateInfoid
                FROM StateInfo
			    
                 WHERE StateInfo.isdeleted=false
                ;
			 

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

