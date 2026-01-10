 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_testimage"
			  (
				  pvar_testimageid Varchar
			  )
			  RETURNS TABLE(
                testany Varchar
,testimage Varchar
,testdocumet Varchar
,testaudio Varchar
,testvideo Varchar
,testcamere Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,testimageid uuid
                
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/10/2026 06:39:53*/
               
              RETURN QUERY
			  SELECT 
				 testimage.testany
,testimage.testimage
,testimage.testdocumet
,testimage.testaudio
,testimage.testvideo
,testimage.testcamere

				 ,testimage.createduser,testimage.createddate,testimage.modifieduser,testimage.modifieddate
				 ,testimage.tenantid
                 ,testimage.testimageid
                    
			  FROM testimage
			  WHERE CAST(testimage.testimageid AS Varchar)=pvar_testimageid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

