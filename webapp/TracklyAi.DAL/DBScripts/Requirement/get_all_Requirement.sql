 
			  
			  CREATE OR REPLACE FUNCTION  "get_all_Requirement"
              (
			  pvar_tenantid Varchar=null,
                pvar_searchterm character varying='',
                pvar_pagesize integer=50,
                pvar_pagenumber integer=0
         
              )
			 RETURNS TABLE(
                project uuid
,requirementno Varchar
,requirementtitle Varchar
,requirementtype Varchar
,requirementdescription text
,detailedspecification text
,linkedrequirement Varchar
,sourcetype Varchar
,sourcedetail Varchar
,submittedby uuid
,submitteddate Timestamp(3)
,prioritylevel Varchar
,businessvalue int
,businessimpact Varchar
,status Varchar
,scopein Varchar
,complexity Varchar
,estimatedefforthour int
,stakeholder Varchar
,primarystakeholder uuid
,businessowner uuid
,technicalowner uuid
,rishlevel Varchar
,riskdescription Varchar
,constraintsin Varchar
,assumptions Varchar
,attachment Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,"Requirementid" uuid
                 
               )
               AS $BODY$
                declare lvar_tenantid varchar[];
                declare lstr_usersid varchar;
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

			    
                RETURN QUERY
			  SELECT 

				 Requirement.project
,Requirement.requirementno
,Requirement.requirementtitle
,Requirement.requirementtype
,Requirement.requirementdescription
,Requirement.detailedspecification
,Requirement.linkedrequirement
,Requirement.sourcetype
,Requirement.sourcedetail
,Requirement.submittedby
,Requirement.submitteddate
,Requirement.prioritylevel
,Requirement.businessvalue
,Requirement.businessimpact
,Requirement.status
,Requirement.scopein
,Requirement.complexity
,Requirement.estimatedefforthour
,Requirement.stakeholder
,Requirement.primarystakeholder
,Requirement.businessowner
,Requirement.technicalowner
,Requirement.rishlevel
,Requirement.riskdescription
,Requirement.constraintsin
,Requirement.assumptions
,Requirement.attachment

				 ,Requirement.createduser,Requirement.createddate,Requirement.modifieduser,Requirement.modifieddate
				,Requirement.tenantid 
                ,Requirement.Requirementid
				 
			  FROM Requirement
			  WHERE
               (lvar_tenantid is null or COALESCE(cast(Requirement.tenantid as varchar),'') = Any(lvar_tenantid))
                 
			   AND Requirement.isdeleted=false
			  
		        AND (((pvar_searchterm is null) or COALESCE(Requirement.Requirementid::varchar,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(Requirement.requirementno,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(Requirement.requirementtitle,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(Requirement.requirementdescription,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(Requirement.detailedspecification,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(Requirement.sourcedetail,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(Requirement.riskdescription,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(Requirement.constraintsin,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(Requirement.assumptions,'') ilike pvar_searchterm)) 
                limit pvar_pagesize offset pvar_pagenumber * pvar_pagesize;
			 

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

