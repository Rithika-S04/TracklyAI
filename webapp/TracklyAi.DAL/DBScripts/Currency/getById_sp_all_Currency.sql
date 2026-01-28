
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_Currency"
              (
			  pvar_Currencyid Varchar
			  )
              RETURNS TABLE(
                "Currencyid" uuid
,country Varchar
,currencyname Varchar
,currencycode Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:59:45*/
			  		 
              RETURN QUERY
			  SELECT  
				 Currency.Currencyid
,CAST(_Country.countryname AS VARCHAR) as country
,Currency.currencyname
,Currency.currencycode

				 ,Currency.createduser,Currency.createddate,Currency.modifieduser,Currency.modifieddate
                 
                 
				 
			  FROM  Currency 
LEFT OUTER JOIN Country _Country ON Currency.country=_Country.Countryid

			  WHERE CAST(Currency.Currencyid AS Varchar)=pvar_Currencyid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

