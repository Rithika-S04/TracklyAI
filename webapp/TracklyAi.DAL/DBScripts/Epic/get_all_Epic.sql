 
			  
			  CREATE OR REPLACE FUNCTION  "get_all_Epic"
              (
			  pvar_tenantid Varchar=null,
                pvar_searchterm character varying='',
                pvar_pagesize integer=50,
                pvar_pagenumber integer=0
         
              )
			 RETURNS TABLE(
                project uuid
,phase uuid
,milestone uuid
,requirement uuid
,requirementdescription text
,linkedrequirement Varchar
,epicname Varchar
,epicdescription text
,epicpriority Varchar
,epicstatus Varchar
,epicowner uuid
,epicstartdate date
,epicduedate date
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,"Epicid" uuid
                 
               )
               AS $BODY$
                declare lvar_tenantid varchar[];
                declare lstr_usersid varchar;
               BEGIN
              /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:48:10*/
               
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

				 Epic.project
,Epic.phase
,Epic.milestone
,Epic.requirement
,Epic.requirementdescription
,Epic.linkedrequirement
,Epic.epicname
,Epic.epicdescription
,Epic.epicpriority
,Epic.epicstatus
,Epic.epicowner
,Epic.epicstartdate
,Epic.epicduedate

				 ,Epic.createduser,Epic.createddate,Epic.modifieduser,Epic.modifieddate
				,Epic.tenantid 
                ,Epic.Epicid
				 
			  FROM Epic
			  WHERE
               (lvar_tenantid is null or COALESCE(cast(Epic.tenantid as varchar),'') = Any(lvar_tenantid))
                 
			   AND Epic.isdeleted=false
			  
		        AND (((pvar_searchterm is null) or COALESCE(Epic.Epicid::varchar,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(Epic.requirementdescription,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(Epic.epicname,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(Epic.epicdescription,'') ilike pvar_searchterm)) 
                limit pvar_pagesize offset pvar_pagenumber * pvar_pagesize;
			 

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

