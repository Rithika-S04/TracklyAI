 
			  
			  CREATE OR REPLACE FUNCTION  "get_all_DatabaseDetails"
              (
			  pvar_tenantid Varchar=null
              )
			 RETURNS TABLE(
                project uuid
,projectdescription text
,status Varchar
,environment Varchar
,databasetype Varchar
,isactive Boolean
,databaseip Varchar
,password Varchar
,portnumber int
,connectionstring Varchar
,verifiedstatus Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,"DatabaseDetailsid" uuid
                 
               )
               AS $BODY$
                declare lvar_tenantid varchar[];
                declare lstr_usersid varchar;
               BEGIN
              /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:46:29*/
              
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

				 DatabaseDetails.project
,DatabaseDetails.projectdescription
,DatabaseDetails.status
,DatabaseDetails.environment
,DatabaseDetails.databasetype
,COALESCE(DatabaseDetails.isactive,true) as isactive
,DatabaseDetails.databaseip
,DatabaseDetails.password
,DatabaseDetails.portnumber
,DatabaseDetails.connectionstring
,DatabaseDetails.verifiedstatus

				 ,DatabaseDetails.createduser,DatabaseDetails.createddate,DatabaseDetails.modifieduser,DatabaseDetails.modifieddate
				,DatabaseDetails.tenantid 
                ,DatabaseDetails.DatabaseDetailsid
				 
			  FROM DatabaseDetails
			  WHERE
               (lvar_tenantid is null or COALESCE(cast(DatabaseDetails.tenantid as varchar),'') = Any(lvar_tenantid))
                 
			   AND DatabaseDetails.isdeleted=false
			  ;
			 

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

