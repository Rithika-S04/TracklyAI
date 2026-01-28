
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_Medium"
              (
			  pvar_Mediumid Varchar
			  )
              RETURNS TABLE(
                "Mediumid" uuid
,mediumname Varchar
,mediumcode Varchar
,mediumdescription Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:59:51*/
			  		 
              RETURN QUERY
			  SELECT  
				 Medium.Mediumid
,Medium.mediumname
,Medium.mediumcode
,Medium.mediumdescription

				 ,Medium.createduser,Medium.createddate,Medium.modifieduser,Medium.modifieddate
                 
                 
				 
			  FROM  Medium 

			  WHERE CAST(Medium.Mediumid AS Varchar)=pvar_Mediumid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

