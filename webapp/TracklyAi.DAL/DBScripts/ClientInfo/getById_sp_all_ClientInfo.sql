
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_ClientInfo"
              (
			  pvar_ClientInfoid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"ClientInfoid" uuid
,clientid Varchar
,clientname Varchar
,email Varchar
,industry Varchar
,companysize Varchar
,billingtier Varchar
,contractstartdate Varchar
,contractenddate Varchar
,paymentterm Varchar
,status Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:47:09*/
			  		 
              RETURN QUERY
			  SELECT  
				 ClientInfo.tenantid
,tenant.businessname as _tenantname
,ClientInfo.ClientInfoid
,ClientInfo.clientid
,ClientInfo.clientname
,ClientInfo.email
,ClientInfo.industry
,ClientInfo.companysize
,ClientInfo.billingtier
,CAST(COALESCE(to_char(ClientInfo.contractstartdate,'dd/MM/yyyy'),'') AS Varchar) as contractstartdate
,CAST(COALESCE(to_char(ClientInfo.contractenddate,'dd/MM/yyyy'),'') AS Varchar) as contractenddate
,ClientInfo.paymentterm
,ClientInfo.status

				 ,ClientInfo.createduser,ClientInfo.createddate,ClientInfo.modifieduser,ClientInfo.modifieddate
                 
                 
				 
			  FROM  ClientInfo 
 LEFT OUTER JOIN tenant ON ClientInfo.tenantid=tenant.tenantid

			  WHERE CAST(ClientInfo.ClientInfoid AS Varchar)=pvar_ClientInfoid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

