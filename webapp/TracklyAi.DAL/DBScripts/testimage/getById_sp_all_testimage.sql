
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_testimage"
              (
			  pvar_testimageid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"testimageid" uuid
,testany Varchar
,testimage Varchar
,testdocumet Varchar
,testaudio Varchar
,testvideo Varchar
,testcamere Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/10/2026 06:39:53*/
			  		 
              RETURN QUERY
			  SELECT  
				 testimage.tenantid
,tenant.businessname as _tenantname
,testimage.testimageid
,testimage.testany
,testimage.testimage
,testimage.testdocumet
,testimage.testaudio
,testimage.testvideo
,testimage.testcamere

				 ,testimage.createduser,testimage.createddate,testimage.modifieduser,testimage.modifieddate
                 
                 
				 
			  FROM  testimage 
 LEFT OUTER JOIN tenant ON testimage.tenantid=tenant.tenantid

			  WHERE CAST(testimage.testimageid AS Varchar)=pvar_testimageid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

