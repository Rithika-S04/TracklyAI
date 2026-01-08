
								        CREATE OR REPLACE FUNCTION  "lookup_Task_supportdetails_support"
								        (
                                        pvar_tenantid Varchar=null

                                        ,pvar_searchterm character varying='',
		pvar_pagesize integer=50,
	pvar_pagenumber integer=0
                                        )
								        RETURNS TABLE("SupportRequestid" Varchar
,supportno Varchar
,supporttitle Varchar
,project Varchar
,supportdescription Varchar
,attachement Varchar
,severity Varchar
,raiseddate Varchar
) 
						 		        AS $BODY$
                                        declare lvar_tenantid varchar[];declare lstr_usersid varchar;
								        BEGIN
								        /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:45:38*/
							            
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



                                        	if(pvar_searchterm is not null and LENGTH(CAST(pvar_searchterm as Varchar)) > 0)
	then
		pvar_searchterm := '%' || pvar_searchterm || '%';
	else
		pvar_searchterm := null;
	end if;
                                        RETURN QUERY        
								        SELECT  
								        CAST(SupportRequest.SupportRequestid AS Varchar) as SupportRequestid,CAST(SupportRequest.supportno AS Varchar) as supportno,CAST(SupportRequest.supporttitle AS Varchar) as supporttitle,CAST(SupportRequest.project AS Varchar) as project,CAST(SupportRequest.supportdescription AS Varchar) as supportdescription,CAST(SupportRequest.attachement AS Varchar) as attachement,CAST(SupportRequest.severity AS Varchar) as severity,CAST(SupportRequest.raiseddate AS Varchar) as raiseddate
								        FROM SupportRequest
								         WHERE COALESCE(cast(SupportRequest.tenantid as varchar),'') = Any(lvar_tenantid) AND SupportRequest.isdeleted=false
 AND  ((pvar_searchterm is null)  or SupportRequest.supportno::varchar ilike pvar_searchterm or  CAST(SupportRequest.SupportRequestid AS Varchar) ilike pvar_searchterm)
 ORDER BY SupportRequest.supportno ASC
                                         limit pvar_pagesize
offset pvar_pagenumber * pvar_pagesize;
								
											
								        END
                                        $BODY$
                                        LANGUAGE plpgsql;

