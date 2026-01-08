 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_SupportRequest"
			  (
				  pvar_SupportRequestid Varchar
			  )
			  RETURNS TABLE(
                project uuid
,projectdescription text
,status Varchar
,projectmodule uuid
,description Varchar
,supportno Varchar
,supporttitle Varchar
,supportdescription text
,attachement Varchar
,severity Varchar
,raiseddate date
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,SupportRequestid uuid
                
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:45:54*/
               
              RETURN QUERY
			  SELECT 
				 SupportRequest.project
,SupportRequest.projectdescription
,SupportRequest.status
,SupportRequest.projectmodule
,SupportRequest.description
,SupportRequest.supportno
,SupportRequest.supporttitle
,SupportRequest.supportdescription
,SupportRequest.attachement
,SupportRequest.severity
,SupportRequest.raiseddate

				 ,SupportRequest.createduser,SupportRequest.createddate,SupportRequest.modifieduser,SupportRequest.modifieddate
				 ,SupportRequest.tenantid
                 ,SupportRequest.SupportRequestid
                    
			  FROM SupportRequest
			  WHERE CAST(SupportRequest.SupportRequestid AS Varchar)=pvar_SupportRequestid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

