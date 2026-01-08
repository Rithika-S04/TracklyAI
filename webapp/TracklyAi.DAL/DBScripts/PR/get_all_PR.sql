 
			  
			  CREATE OR REPLACE FUNCTION  "get_all_PR"
              (
			  pvar_tenantid Varchar=null,
                pvar_searchterm character varying='',
                pvar_pagesize integer=50,
                pvar_pagenumber integer=0
         
              )
			 RETURNS TABLE(
                sourcebranch Varchar
,targetbranch Varchar
,title Varchar
,description text
,assignee Varchar
,reviewer Varchar
,label Varchar
,mergecanstart Varchar
,scheduleddate Timestamp(3)
,commits text
,changes text
,reviewcomment text
,mergedby Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,"PRid" uuid
                 
               )
               AS $BODY$
                declare lvar_tenantid varchar[];
                declare lstr_usersid varchar;
               BEGIN
              /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:45:58*/
               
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

				 PR.sourcebranch
,PR.targetbranch
,PR.title
,PR.description
,PR.assignee
,PR.reviewer
,PR.label
,PR.mergecanstart
,PR.scheduleddate
,PR.commits
,PR.changes
,PR.reviewcomment
,PR.mergedby

				 ,PR.createduser,PR.createddate,PR.modifieduser,PR.modifieddate
				,PR.tenantid 
                ,PR.PRid
				 
			  FROM PR
			  WHERE
               (lvar_tenantid is null or COALESCE(cast(PR.tenantid as varchar),'') = Any(lvar_tenantid))
                 
			   AND PR.isdeleted=false
			  
		        AND (((pvar_searchterm is null) or COALESCE(PR.PRid::varchar,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(PR.sourcebranch,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(PR.targetbranch,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(PR.title,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(PR.description,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(PR.assignee,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(PR.reviewer,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(PR.commits,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(PR.changes,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(PR.reviewcomment,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(PR.mergedby,'') ilike pvar_searchterm)) 
                limit pvar_pagesize offset pvar_pagenumber * pvar_pagesize;
			 

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

