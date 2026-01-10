
			  CREATE OR REPLACE FUNCTION  "testimage_List"
              (pvar_tenantid Varchar
)
			  RETURNS TABLE(tenantid uuid
,_tenantName Varchar(128)
,testimageid uuid
,testany Varchar,testimage Varchar,testdocumet Varchar,testaudio Varchar,testvideo Varchar,testcamere Varchar,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
)
			  AS $BODY$
              declare lvar_tenantid varchar[];declare lstr_usersid varchar;
              
			  BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/10/2026 06:39:53*/
			  		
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
				testimage.tenantid
,tenant.businessname as _tenantName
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

				WHERE (lvar_tenantid is null or COALESCE(cast(testimage.tenantid as varchar), '') = Any(lvar_tenantid)) AND testimage.isdeleted=false

				 ORDER BY testimage.createddate DESC;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

