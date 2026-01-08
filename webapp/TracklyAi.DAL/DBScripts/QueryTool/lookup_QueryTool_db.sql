
								CREATE OR REPLACE FUNCTION  "lookup_QueryTool_db"
								(
                                pvar_tenantid Varchar=null

                                
                                )
								RETURNS TABLE("DatabaseDetailsid" Varchar
,environment Varchar
,databaseip Varchar
,password Varchar
,status Varchar
,databasetype Varchar
,isactive Varchar
,portnumber Varchar
,connectionstring Varchar
) 
						 		AS $BODY$
                                declare lvar_tenantid varchar[];declare lstr_usersid varchar;
								BEGIN
								/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:46:21*/
							    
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
								CAST(DatabaseDetails.DatabaseDetailsid AS Varchar) as DatabaseDetailsid,CAST(DatabaseDetails.environment AS Varchar) as environment,CAST(DatabaseDetails.databaseip AS Varchar) as databaseip,CAST(DatabaseDetails.password AS Varchar) as password,CAST(DatabaseDetails.status AS Varchar) as status,CAST(DatabaseDetails.databasetype AS Varchar) as databasetype,CAST(DatabaseDetails.isactive AS Varchar) as isactive,CAST(DatabaseDetails.portnumber AS Varchar) as portnumber,CAST(DatabaseDetails.connectionstring AS Varchar) as connectionstring
								FROM DatabaseDetails
								 WHERE COALESCE(cast(DatabaseDetails.tenantid as varchar),'') = Any(lvar_tenantid) AND DatabaseDetails.isdeleted=false

 ORDER BY DatabaseDetails.environment ASC
                                ;
								
											
								END
                                $BODY$
                                LANGUAGE plpgsql;

