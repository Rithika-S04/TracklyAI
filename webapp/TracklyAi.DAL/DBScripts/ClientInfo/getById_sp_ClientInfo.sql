 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_ClientInfo"
			  (
				  pvar_ClientInfoid Varchar
			  )
			  RETURNS TABLE(
                clientid Varchar
,clientname Varchar
,email Varchar
,industry Varchar
,companysize Varchar
,billingtier Varchar
,contractstartdate date
,contractenddate date
,paymentterm Varchar
,status Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,ClientInfoid uuid
                
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:47:09*/
               
              RETURN QUERY
			  SELECT 
				 ClientInfo.clientid
,ClientInfo.clientname
,ClientInfo.email
,ClientInfo.industry
,ClientInfo.companysize
,ClientInfo.billingtier
,ClientInfo.contractstartdate
,ClientInfo.contractenddate
,ClientInfo.paymentterm
,ClientInfo.status

				 ,ClientInfo.createduser,ClientInfo.createddate,ClientInfo.modifieduser,ClientInfo.modifieddate
				 ,ClientInfo.tenantid
                 ,ClientInfo.ClientInfoid
                    
			  FROM ClientInfo
			  WHERE CAST(ClientInfo.ClientInfoid AS Varchar)=pvar_ClientInfoid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

