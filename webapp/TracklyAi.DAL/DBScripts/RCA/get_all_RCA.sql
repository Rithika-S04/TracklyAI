 
			  
			  CREATE OR REPLACE FUNCTION  "get_all_RCA"
              (
			  pvar_tenantid Varchar=null,
                pvar_searchterm character varying='',
                pvar_pagesize integer=50,
                pvar_pagenumber integer=0
         
              )
			 RETURNS TABLE(
                rcano Varchar
,task uuid
,preparedby uuid
,origintype Varchar
,phaseintroduced Varchar
,phasedetected Varchar
,defectdescription text
,rootcausetype Varchar
,rootcausesummary text
,whyanalysis text
,contributingfactors text
,correctiveaction text
,preventiveaction text
,reviewedby uuid
,reviewercomments text
,nextstep Varchar
,estimatedhrs int
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,"RCAid" uuid
                 
               )
               AS $BODY$
                declare lvar_tenantid varchar[];
                declare lstr_usersid varchar;
               BEGIN
              /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:58:13*/
               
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

				 RCA.rcano
,RCA.task
,RCA.preparedby
,RCA.origintype
,RCA.phaseintroduced
,RCA.phasedetected
,RCA.defectdescription
,RCA.rootcausetype
,RCA.rootcausesummary
,RCA.whyanalysis
,RCA.contributingfactors
,RCA.correctiveaction
,RCA.preventiveaction
,RCA.reviewedby
,RCA.reviewercomments
,RCA.nextstep
,RCA.estimatedhrs

				 ,RCA.createduser,RCA.createddate,RCA.modifieduser,RCA.modifieddate
				,RCA.tenantid 
                ,RCA.RCAid
				 
			  FROM RCA
			  WHERE
               (lvar_tenantid is null or COALESCE(cast(RCA.tenantid as varchar),'') = Any(lvar_tenantid))
                 
			   AND RCA.isdeleted=false
			  
		        AND (((pvar_searchterm is null) or COALESCE(RCA.RCAid::varchar,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(RCA.rcano,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(RCA.origintype,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(RCA.phaseintroduced,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(RCA.phasedetected,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(RCA.defectdescription,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(RCA.rootcausetype,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(RCA.rootcausesummary,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(RCA.whyanalysis,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(RCA.contributingfactors,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(RCA.correctiveaction,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(RCA.preventiveaction,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(RCA.reviewercomments,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(RCA.nextstep,'') ilike pvar_searchterm)) 
                limit pvar_pagesize offset pvar_pagenumber * pvar_pagesize;
			 

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

