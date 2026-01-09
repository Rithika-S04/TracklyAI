
								CREATE OR REPLACE FUNCTION  "lookup_Epic_phase"
								(
                                pvar_tenantid Varchar=null
,pvar_project Varchar(50)=null

                                ,pvar_searchterm character varying='',
		pvar_pagesize integer=50,
	pvar_pagenumber integer=0
                                )
								RETURNS TABLE("Phaseid" Varchar
,phasename Varchar
,status Varchar
) 
						 		AS $BODY$
                                declare lvar_tenantid varchar[];declare lstr_usersid varchar;
								BEGIN
								/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/09/2026 07:29:32*/
							    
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
								CAST(Phase.Phaseid AS Varchar) as Phaseid,CAST(Phase.phasename AS Varchar) as phasename,CAST(Phase.status AS Varchar) as status
								FROM Phase
								 WHERE COALESCE(cast(Phase.tenantid as varchar),'') = Any(lvar_tenantid) AND Phase.isdeleted=false
AND (pvar_project IS NOT NULL AND CAST( Phase.project AS Varchar) = pvar_project)
 AND  ((pvar_searchterm is null)  or Phase.phasename::varchar ilike pvar_searchterm or Phase.status::varchar ilike pvar_searchterm or  CAST(Phase.Phaseid AS Varchar) ilike pvar_searchterm)
 ORDER BY Phase.status ASC
                                 limit pvar_pagesize
offset pvar_pagenumber * pvar_pagesize;
								
											
								END
                                $BODY$
                                LANGUAGE plpgsql;

