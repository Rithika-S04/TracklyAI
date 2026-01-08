
			  CREATE OR REPLACE FUNCTION  "Currency_List"
              ()
			  RETURNS TABLE(Currencyid uuid
,country uuid,country_master Varchar,currencyname Varchar,currencycode Varchar,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
)
			  AS $BODY$
              
              
			  BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:46:59*/
			  		
              
                RETURN QUERY
				SELECT  
				Currency.Currencyid
,Currency.country
,CAST(_Country.countryname AS VARCHAR) as country_master
,Currency.currencyname
,Currency.currencycode

				
				,Currency.createduser,Currency.createddate,Currency.modifieduser,Currency.modifieddate
				FROM  Currency 
LEFT OUTER JOIN Country _Country ON Currency.country=_Country.Countryid

				WHERE Currency.isdeleted=false 

				 ORDER BY Currency.createddate DESC;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

