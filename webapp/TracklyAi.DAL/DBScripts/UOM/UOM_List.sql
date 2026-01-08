
			  CREATE OR REPLACE FUNCTION  "UOM_List"
              ()
			  RETURNS TABLE(UOMid uuid
,uomname Varchar,uomcode Varchar,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
)
			  AS $BODY$
              
              
			  BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:46:54*/
			  		
              
                RETURN QUERY
				SELECT  
				UOM.UOMid
,UOM.uomname
,UOM.uomcode

				
				,UOM.createduser,UOM.createddate,UOM.modifieduser,UOM.modifieddate
				FROM  UOM 

				WHERE UOM.isdeleted=false 

				 ORDER BY UOM.createddate DESC;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

