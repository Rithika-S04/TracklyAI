
			  CREATE OR REPLACE FUNCTION  "RCA_List"
              (pvar_tenantid Varchar
,pvar_pagesize integer
,pvar_pagenumber integer
,pvar_searchterm varchar
,pvar_sort_fields json



                )
			  RETURNS json
			  AS $BODY$
               declare local_sortcolumn_array text[] = (
	                select array_agg(col) from json_to_recordset(pvar_sort_fields) as x(col text, dir text)
                );
                declare local_sortorder_array text[] = (
	                select array_agg(dir) from json_to_recordset(pvar_sort_fields) as x(col text, dir text)	
                );          
              declare lvar_tenantid varchar[];declare lstr_usersid varchar;  
               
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
              
                    RETURN json_build_object(
                    'count'
                    ,(SELECT  
                    COUNT(*)
                    FROM  RCA 
 LEFT OUTER JOIN tenant ON RCA.tenantid=tenant.tenantid
LEFT OUTER JOIN Task _Task ON RCA.task=_Task.Taskid
LEFT OUTER JOIN users __users ON RCA.preparedby=__users.usersid
LEFT OUTER JOIN users ___users ON RCA.reviewedby=___users.usersid

                    WHERE (lvar_tenantid is null or COALESCE(cast(RCA.tenantid as varchar), '') = Any(lvar_tenantid)) AND RCA.isdeleted=false
 AND ( ((pvar_searchterm is null) or COALESCE(tenant.businessname::varchar,'') ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(RCA.rcano AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_Task.tasknumber AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(__users.username||' '||__users.userrole AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(RCA.origintype AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(RCA.phaseintroduced AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(RCA.phasedetected AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(RCA.defectdescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(RCA.rootcausetype AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(RCA.rootcausesummary AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(RCA.whyanalysis AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(RCA.contributingfactors AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(RCA.correctiveaction AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(RCA.preventiveaction AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(___users.username||' '||___users.userrole AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(RCA.reviewercomments AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(RCA.nextstep AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(RCA.estimatedhrs AS VARCHAR) ilike pvar_searchterm)
))                   
                    ,'detail'
                    ,(SELECT json_agg(row_to_json(d)) FROM (
                    SELECT  
                    RCA.tenantid
,tenant.businessname as _tenantName
,RCA.RCAid
,RCA.rcano
,RCA.task
,CAST(_Task.tasknumber AS VARCHAR) as task_master
,RCA.preparedby
,CAST(__users.username||' '||__users.userrole AS VARCHAR) as preparedby_master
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
,CAST(___users.username||' '||___users.userrole AS VARCHAR) as reviewedby_master
,RCA.reviewercomments
,RCA.nextstep
,RCA.estimatedhrs

                    
                    ,RCA.createduser,RCA.createddate,RCA.modifieduser,RCA.modifieddate
                    FROM  RCA 
 LEFT OUTER JOIN tenant ON RCA.tenantid=tenant.tenantid
LEFT OUTER JOIN Task _Task ON RCA.task=_Task.Taskid
LEFT OUTER JOIN users __users ON RCA.preparedby=__users.usersid
LEFT OUTER JOIN users ___users ON RCA.reviewedby=___users.usersid

                    WHERE (lvar_tenantid is null or COALESCE(cast(RCA.tenantid as varchar), '') = Any(lvar_tenantid)) AND RCA.isdeleted=false

                     AND ( ((pvar_searchterm is null) or COALESCE(tenant.businessname::varchar,'') ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(RCA.rcano AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_Task.tasknumber AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(__users.username||' '||__users.userrole AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(RCA.origintype AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(RCA.phaseintroduced AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(RCA.phasedetected AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(RCA.defectdescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(RCA.rootcausetype AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(RCA.rootcausesummary AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(RCA.whyanalysis AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(RCA.contributingfactors AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(RCA.correctiveaction AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(RCA.preventiveaction AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(___users.username||' '||___users.userrole AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(RCA.reviewercomments AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(RCA.nextstep AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(RCA.estimatedhrs AS VARCHAR) ilike pvar_searchterm)
) 
                    ORDER BY 
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'rcano' THEN RCA.rcano::TEXT
WHEN 'rcano' THEN RCA.rcano::TEXT
WHEN 'task' THEN _Task.tasknumber::TEXT
WHEN 'preparedby' THEN __users.username||' '||__users.userrole::TEXT
WHEN 'origintype' THEN RCA.origintype::TEXT
WHEN 'phaseintroduced' THEN RCA.phaseintroduced::TEXT
WHEN 'phasedetected' THEN RCA.phasedetected::TEXT
WHEN 'defectdescription' THEN RCA.defectdescription::TEXT
WHEN 'defectdescription' THEN RCA.defectdescription::TEXT
WHEN 'rootcausetype' THEN RCA.rootcausetype::TEXT
WHEN 'rootcausesummary' THEN RCA.rootcausesummary::TEXT
WHEN 'rootcausesummary' THEN RCA.rootcausesummary::TEXT
WHEN 'whyanalysis' THEN RCA.whyanalysis::TEXT
WHEN 'whyanalysis' THEN RCA.whyanalysis::TEXT
WHEN 'contributingfactors' THEN RCA.contributingfactors::TEXT
WHEN 'contributingfactors' THEN RCA.contributingfactors::TEXT
WHEN 'correctiveaction' THEN RCA.correctiveaction::TEXT
WHEN 'correctiveaction' THEN RCA.correctiveaction::TEXT
WHEN 'preventiveaction' THEN RCA.preventiveaction::TEXT
WHEN 'preventiveaction' THEN RCA.preventiveaction::TEXT
WHEN 'reviewedby' THEN ___users.username||' '||___users.userrole::TEXT
WHEN 'reviewercomments' THEN RCA.reviewercomments::TEXT
WHEN 'reviewercomments' THEN RCA.reviewercomments::TEXT
WHEN 'nextstep' THEN RCA.nextstep::TEXT
WHEN 'estimatedhrs' THEN RCA.estimatedhrs::TEXT
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC
,
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'estimatedhrs' THEN RCA.estimatedhrs::NUMERIC
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'rcano' THEN RCA.rcano::TEXT
WHEN 'rcano' THEN RCA.rcano::TEXT
WHEN 'task' THEN _Task.tasknumber::TEXT
WHEN 'preparedby' THEN __users.username||' '||__users.userrole::TEXT
WHEN 'origintype' THEN RCA.origintype::TEXT
WHEN 'phaseintroduced' THEN RCA.phaseintroduced::TEXT
WHEN 'phasedetected' THEN RCA.phasedetected::TEXT
WHEN 'defectdescription' THEN RCA.defectdescription::TEXT
WHEN 'defectdescription' THEN RCA.defectdescription::TEXT
WHEN 'rootcausetype' THEN RCA.rootcausetype::TEXT
WHEN 'rootcausesummary' THEN RCA.rootcausesummary::TEXT
WHEN 'rootcausesummary' THEN RCA.rootcausesummary::TEXT
WHEN 'whyanalysis' THEN RCA.whyanalysis::TEXT
WHEN 'whyanalysis' THEN RCA.whyanalysis::TEXT
WHEN 'contributingfactors' THEN RCA.contributingfactors::TEXT
WHEN 'contributingfactors' THEN RCA.contributingfactors::TEXT
WHEN 'correctiveaction' THEN RCA.correctiveaction::TEXT
WHEN 'correctiveaction' THEN RCA.correctiveaction::TEXT
WHEN 'preventiveaction' THEN RCA.preventiveaction::TEXT
WHEN 'preventiveaction' THEN RCA.preventiveaction::TEXT
WHEN 'reviewedby' THEN ___users.username||' '||___users.userrole::TEXT
WHEN 'reviewercomments' THEN RCA.reviewercomments::TEXT
WHEN 'reviewercomments' THEN RCA.reviewercomments::TEXT
WHEN 'nextstep' THEN RCA.nextstep::TEXT
WHEN 'estimatedhrs' THEN RCA.estimatedhrs::TEXT
			
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END DESC
,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'estimatedhrs' THEN RCA.estimatedhrs::NUMERIC
			
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END DESC

                    limit pvar_pagesize
                    offset pvar_pagenumber * pvar_pagesize			 	
			 	
                    ) d));
	
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

