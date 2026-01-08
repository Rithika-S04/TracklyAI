
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_Country"
              (
			  pvar_Countryid Varchar
			  )
              RETURNS TABLE(
                "Countryid" uuid
,countryname Varchar
,countrycode Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:46:43*/
			  		 
              RETURN QUERY
			  SELECT  
				 Country.Countryid
,Country.countryname
,Country.countrycode

				 ,Country.createduser,Country.createddate,Country.modifieduser,Country.modifieddate
                 
                 
				 
			  FROM  Country 

			  WHERE CAST(Country.Countryid AS Varchar)=pvar_Countryid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

