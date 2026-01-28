
			  CREATE OR REPLACE FUNCTION  "State_Info_List"
              ()
			  RETURNS TABLE(StateInfoid uuid
,country uuid,country_master Varchar,statename Varchar,statecode Varchar,createduser uuid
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
,StateInfo.country
,CAST(_Country.countryname AS VARCHAR) as country_master
,StateInfo.statename
,StateInfo.statecode

				
				,StateInfo.createduser,StateInfo.createddate,StateInfo.modifieduser,StateInfo.modifieddate
				FROM  StateInfo 
LEFT OUTER JOIN Country _Country ON StateInfo.country=_Country.Countryid

				WHERE StateInfo.isdeleted=false 

				 ORDER BY StateInfo.createddate DESC;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

