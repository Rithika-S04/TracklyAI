 
			  
			  CREATE OR REPLACE FUNCTION  "get_all_Currency"
              (
			  pvar_tenantid Varchar=null
              )
			  RETURNS TABLE(
                country uuid
,currencyname Varchar
,currencycode Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                ,"Currencyid" uuid
               )
               AS $BODY$
               BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:59:45*/

			 
                RETURN QUERY
                SELECT 
                Currency.country
,Currency.currencyname
,Currency.currencycode

                ,Currency.createduser,Currency.createddate,Currency.modifieduser,Currency.modifieddate
                ,Currency.Currencyid
                FROM Currency
			    
                 WHERE Currency.isdeleted=false
                ;
			 

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

