 
			  
			  CREATE OR REPLACE FUNCTION  "get_all_UOM"
              (
			  pvar_tenantid Varchar=null
              )
			  RETURNS TABLE(
                uomname Varchar
,uomcode Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                ,"UOMid" uuid
               )
               AS $BODY$
               BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:46:54*/

			 
                RETURN QUERY
                SELECT 
                UOM.uomname
,UOM.uomcode

                ,UOM.createduser,UOM.createddate,UOM.modifieduser,UOM.modifieddate
                ,UOM.UOMid
                FROM UOM
			    
                 WHERE UOM.isdeleted=false
                ;
			 

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

