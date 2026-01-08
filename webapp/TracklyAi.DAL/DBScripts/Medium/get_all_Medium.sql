 
			  
			  CREATE OR REPLACE FUNCTION  "get_all_Medium"
              (
			  pvar_tenantid Varchar=null
              )
			  RETURNS TABLE(
                mediumname Varchar
,mediumcode Varchar
,mediumdescription Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                ,"Mediumid" uuid
               )
               AS $BODY$
               BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:47:04*/

			 
                RETURN QUERY
                SELECT 
                Medium.mediumname
,Medium.mediumcode
,Medium.mediumdescription

                ,Medium.createduser,Medium.createddate,Medium.modifieduser,Medium.modifieddate
                ,Medium.Mediumid
                FROM Medium
			    
                 WHERE Medium.isdeleted=false
                ;
			 

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

