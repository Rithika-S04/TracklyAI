
			  CREATE OR REPLACE FUNCTION  "Requirement_List"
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
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/09/2026 07:59:27*/
			  		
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
                    FROM  Requirement 
 LEFT OUTER JOIN tenant ON Requirement.tenantid=tenant.tenantid
INNER JOIN Project _Project ON Requirement.project=_Project.Projectid
INNER JOIN users __users ON Requirement.submittedby=__users.usersid
LEFT OUTER JOIN users ___users ON Requirement.primarystakeholder=___users.usersid
LEFT OUTER JOIN users ____users ON Requirement.businessowner=____users.usersid
LEFT OUTER JOIN users _____users ON Requirement.technicalowner=_____users.usersid

                    WHERE (lvar_tenantid is null or COALESCE(cast(Requirement.tenantid as varchar), '') = Any(lvar_tenantid)) AND Requirement.isdeleted=false
 AND ( ((pvar_searchterm is null) or COALESCE(tenant.businessname::varchar,'') ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_Project.projectname||' '||_Project.projectno AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.requirementno AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.requirementtitle AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.requirementtype AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.requirementdescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.detailedspecification AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.linkedrequirement AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.sourcetype AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.sourcedetail AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(__users.username||' '||__users.userrole AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Requirement.submitteddate,'dd/MM/yyyy HH24:MI'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.prioritylevel AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.businessvalue AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.businessimpact AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.status AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.scopein AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.complexity AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.estimatedefforthour AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.stakeholder AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(___users.username||' '||___users.userrole AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(____users.username||' '||____users.userrole AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_____users.username||' '||_____users.userrole AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.rishlevel AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.riskdescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.constraintsin AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.assumptions AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.attachment AS VARCHAR) ilike pvar_searchterm)
))                   
                    ,'detail'
                    ,(SELECT json_agg(row_to_json(d)) FROM (
                    SELECT  
                    Requirement.tenantid
,tenant.businessname as _tenantName
,Requirement.Requirementid
,Requirement.project
,CAST(_Project.projectname||' '||_Project.projectno AS VARCHAR) as project_master
,Requirement.requirementno
,Requirement.requirementtitle
,Requirement.requirementtype
,Requirement.requirementdescription
,Requirement.detailedspecification
,Requirement.linkedrequirement
,Requirement.sourcetype
,Requirement.sourcedetail
,Requirement.submittedby
,CAST(__users.username||' '||__users.userrole AS VARCHAR) as submittedby_master
,CAST(COALESCE(to_char(Requirement.submitteddate,'dd/MM/yyyy HH24:MI'),'') AS Varchar) as submitteddate
,Requirement.prioritylevel
,Requirement.businessvalue
,Requirement.businessimpact
,Requirement.status
,Requirement.scopein
,Requirement.complexity
,Requirement.estimatedefforthour
,Requirement.stakeholder
,Requirement.primarystakeholder
,CAST(___users.username||' '||___users.userrole AS VARCHAR) as primarystakeholder_master
,Requirement.businessowner
,CAST(____users.username||' '||____users.userrole AS VARCHAR) as businessowner_master
,Requirement.technicalowner
,CAST(_____users.username||' '||_____users.userrole AS VARCHAR) as technicalowner_master
,Requirement.rishlevel
,Requirement.riskdescription
,Requirement.constraintsin
,Requirement.assumptions
,Requirement.attachment

                    ,
                (SELECT json_agg(J) FROM (SELECT   
				 Requirement_referenceslink.referencename as "Reference Name"
,Requirement_referenceslink.url as "URL"

		 	   FROM  Requirement_referenceslink 

			  WHERE Requirement.Requirementid =Requirement_referenceslink.Requirementid
AND COALESCE(Requirement_referenceslink.isdeleted,false) = false 
) J)
			    as automaton_Requirement_referenceslink

                    ,Requirement.createduser,Requirement.createddate,Requirement.modifieduser,Requirement.modifieddate
                    FROM  Requirement 
 LEFT OUTER JOIN tenant ON Requirement.tenantid=tenant.tenantid
INNER JOIN Project _Project ON Requirement.project=_Project.Projectid
INNER JOIN users __users ON Requirement.submittedby=__users.usersid
LEFT OUTER JOIN users ___users ON Requirement.primarystakeholder=___users.usersid
LEFT OUTER JOIN users ____users ON Requirement.businessowner=____users.usersid
LEFT OUTER JOIN users _____users ON Requirement.technicalowner=_____users.usersid

                    WHERE (lvar_tenantid is null or COALESCE(cast(Requirement.tenantid as varchar), '') = Any(lvar_tenantid)) AND Requirement.isdeleted=false

                     AND ( ((pvar_searchterm is null) or COALESCE(tenant.businessname::varchar,'') ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_Project.projectname||' '||_Project.projectno AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.requirementno AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.requirementtitle AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.requirementtype AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.requirementdescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.detailedspecification AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.linkedrequirement AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.sourcetype AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.sourcedetail AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(__users.username||' '||__users.userrole AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(COALESCE(to_char(Requirement.submitteddate,'dd/MM/yyyy HH24:MI'),'') AS Varchar) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.prioritylevel AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.businessvalue AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.businessimpact AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.status AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.scopein AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.complexity AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.estimatedefforthour AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.stakeholder AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(___users.username||' '||___users.userrole AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(____users.username||' '||____users.userrole AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_____users.username||' '||_____users.userrole AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.rishlevel AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.riskdescription AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.constraintsin AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.assumptions AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Requirement.attachment AS VARCHAR) ilike pvar_searchterm)
) 
                    ORDER BY 
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'project' THEN _Project.projectname||' '||_Project.projectno::TEXT
WHEN 'requirementno' THEN Requirement.requirementno::TEXT
WHEN 'requirementno' THEN Requirement.requirementno::TEXT
WHEN 'requirementtitle' THEN Requirement.requirementtitle::TEXT
WHEN 'requirementtype' THEN Requirement.requirementtype::TEXT
WHEN 'requirementdescription' THEN Requirement.requirementdescription::TEXT
WHEN 'requirementdescription' THEN Requirement.requirementdescription::TEXT
WHEN 'detailedspecification' THEN Requirement.detailedspecification::TEXT
WHEN 'detailedspecification' THEN Requirement.detailedspecification::TEXT
WHEN 'linkedrequirement' THEN Requirement.linkedrequirement::TEXT
WHEN 'linkedrequirement' THEN Requirement.linkedrequirement::TEXT
WHEN 'sourcetype' THEN Requirement.sourcetype::TEXT
WHEN 'sourcedetail' THEN Requirement.sourcedetail::TEXT
WHEN 'submittedby' THEN __users.username||' '||__users.userrole::TEXT
WHEN 'prioritylevel' THEN Requirement.prioritylevel::TEXT
WHEN 'businessvalue' THEN Requirement.businessvalue::TEXT
WHEN 'businessimpact' THEN Requirement.businessimpact::TEXT
WHEN 'status' THEN Requirement.status::TEXT
WHEN 'scopein' THEN Requirement.scopein::TEXT
WHEN 'complexity' THEN Requirement.complexity::TEXT
WHEN 'estimatedefforthour' THEN Requirement.estimatedefforthour::TEXT
WHEN 'stakeholder' THEN Requirement.stakeholder::TEXT
WHEN 'stakeholder' THEN Requirement.stakeholder::TEXT
WHEN 'primarystakeholder' THEN ___users.username||' '||___users.userrole::TEXT
WHEN 'businessowner' THEN ____users.username||' '||____users.userrole::TEXT
WHEN 'technicalowner' THEN _____users.username||' '||_____users.userrole::TEXT
WHEN 'rishlevel' THEN Requirement.rishlevel::TEXT
WHEN 'riskdescription' THEN Requirement.riskdescription::TEXT
WHEN 'constraintsin' THEN Requirement.constraintsin::TEXT
WHEN 'assumptions' THEN Requirement.assumptions::TEXT
WHEN 'attachment' THEN Requirement.attachment::TEXT
WHEN 'attachment' THEN Requirement.attachment::TEXT
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC
,
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'submitteddate' THEN Requirement.submitteddate
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC,
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'businessvalue' THEN Requirement.businessvalue::NUMERIC
WHEN 'estimatedefforthour' THEN Requirement.estimatedefforthour::NUMERIC
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'project' THEN _Project.projectname||' '||_Project.projectno::TEXT
WHEN 'requirementno' THEN Requirement.requirementno::TEXT
WHEN 'requirementno' THEN Requirement.requirementno::TEXT
WHEN 'requirementtitle' THEN Requirement.requirementtitle::TEXT
WHEN 'requirementtype' THEN Requirement.requirementtype::TEXT
WHEN 'requirementdescription' THEN Requirement.requirementdescription::TEXT
WHEN 'requirementdescription' THEN Requirement.requirementdescription::TEXT
WHEN 'detailedspecification' THEN Requirement.detailedspecification::TEXT
WHEN 'detailedspecification' THEN Requirement.detailedspecification::TEXT
WHEN 'linkedrequirement' THEN Requirement.linkedrequirement::TEXT
WHEN 'linkedrequirement' THEN Requirement.linkedrequirement::TEXT
WHEN 'sourcetype' THEN Requirement.sourcetype::TEXT
WHEN 'sourcedetail' THEN Requirement.sourcedetail::TEXT
WHEN 'submittedby' THEN __users.username||' '||__users.userrole::TEXT
WHEN 'prioritylevel' THEN Requirement.prioritylevel::TEXT
WHEN 'businessvalue' THEN Requirement.businessvalue::TEXT
WHEN 'businessimpact' THEN Requirement.businessimpact::TEXT
WHEN 'status' THEN Requirement.status::TEXT
WHEN 'scopein' THEN Requirement.scopein::TEXT
WHEN 'complexity' THEN Requirement.complexity::TEXT
WHEN 'estimatedefforthour' THEN Requirement.estimatedefforthour::TEXT
WHEN 'stakeholder' THEN Requirement.stakeholder::TEXT
WHEN 'stakeholder' THEN Requirement.stakeholder::TEXT
WHEN 'primarystakeholder' THEN ___users.username||' '||___users.userrole::TEXT
WHEN 'businessowner' THEN ____users.username||' '||____users.userrole::TEXT
WHEN 'technicalowner' THEN _____users.username||' '||_____users.userrole::TEXT
WHEN 'rishlevel' THEN Requirement.rishlevel::TEXT
WHEN 'riskdescription' THEN Requirement.riskdescription::TEXT
WHEN 'constraintsin' THEN Requirement.constraintsin::TEXT
WHEN 'assumptions' THEN Requirement.assumptions::TEXT
WHEN 'attachment' THEN Requirement.attachment::TEXT
WHEN 'attachment' THEN Requirement.attachment::TEXT
			
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END DESC
,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'submitteddate' THEN Requirement.submitteddate
			
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END DESC
,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'businessvalue' THEN Requirement.businessvalue::NUMERIC
WHEN 'estimatedefforthour' THEN Requirement.estimatedefforthour::NUMERIC
			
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

