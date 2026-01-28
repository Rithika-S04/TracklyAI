
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_StateInfo"
              (
			  pvar_StateInfoid Varchar
			  )
              RETURNS TABLE(
                "StateInfoid" uuid
,country Varchar
,statename Varchar
,statecode Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:59:34*/
			  		 
              RETURN QUERY
			  SELECT  
				 StateInfo.StateInfoid
,CAST(_Country.countryname AS VARCHAR) as country
,StateInfo.statename
,StateInfo.statecode

				 ,StateInfo.createduser,StateInfo.createddate,StateInfo.modifieduser,StateInfo.modifieddate
                 
                 
				 
			  FROM  StateInfo 
LEFT OUTER JOIN Country _Country ON StateInfo.country=_Country.Countryid

			  WHERE CAST(StateInfo.StateInfoid AS Varchar)=pvar_StateInfoid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

