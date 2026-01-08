
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_UOM"
              (
			  pvar_UOMid Varchar
			  )
              RETURNS TABLE(
                "UOMid" uuid
,uomname Varchar
,uomcode Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:46:53*/
			  		 
              RETURN QUERY
			  SELECT  
				 UOM.UOMid
,UOM.uomname
,UOM.uomcode

				 ,UOM.createduser,UOM.createddate,UOM.modifieduser,UOM.modifieddate
                 
                 
				 
			  FROM  UOM 

			  WHERE CAST(UOM.UOMid AS Varchar)=pvar_UOMid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

