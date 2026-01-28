
			  CREATE OR REPLACE FUNCTION  "Client_Info_List"
              (pvar_tenantid Varchar
)
			  RETURNS TABLE(tenantid uuid
,_tenantName Varchar(128)
,ClientInfoid uuid
,clientid Varchar,clientname Varchar,email Varchar,industry Varchar,companysize Varchar,billingtier Varchar,contractstartdate Varchar,contractenddate Varchar,paymentterm Varchar,status Varchar,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
)
			  AS $BODY$
              declare lvar_tenantid varchar[];declare lstr_usersid varchar;
              
			  BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:59:57*/
			  		
                SELECT  SPLIT_PART(pvar_tenantid, '|', 1),SPLIT_PART(pvar_tenantid, '|', 2) into lstr_usersid,pvar_tenantid;
		        
                if(pvar_tenantid is null or pvar_tenantid='' or pvar_tenantid='00000000-0000-0000-0000-000000000000')	
				then
                    SELECT STRING_TO_ARRAY(viewertenantids, ',') into lvar_tenantid
				    FROM users where users.usersid::varchar=lstr_usersid;	
                    if(lvar_tenantid is NULL)
					then 
						SELECT array_agg(tenant.tenantid) INTO lvar_tenantid FROM tenant;
               
					end if;
                else 
				  lvar_tenantid=ARRAY[pvar_tenantid];
                end if;
                lvar_tenantid := lvar_tenantid || ARRAY[''::character varying] || ARRAY['00000000-0000-0000-0000-000000000000'::character varying];



              
                RETURN QUERY
				SELECT  
				ClientInfo.tenantid
,tenant.businessname as _tenantName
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

				WHERE (lvar_tenantid is null or COALESCE(cast(ClientInfo.tenantid as varchar), '') = Any(lvar_tenantid)) AND ClientInfo.isdeleted=false

				 ORDER BY ClientInfo.createddate DESC;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

