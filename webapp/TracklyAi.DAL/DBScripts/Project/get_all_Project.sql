 
			  
			  CREATE OR REPLACE FUNCTION  "get_all_Project"
              (
			  pvar_tenantid Varchar=null,
                pvar_searchterm character varying='',
                pvar_pagesize integer=50,
                pvar_pagenumber integer=0
         
              )
			 RETURNS TABLE(
                projectno Varchar
,projectname Varchar
,projectdescription text
,projectowner uuid
,projecttype uuid
,projectcategory uuid
,startdate date
,estimatedenddate date
,actualenddate date
,deadline date
,healthstatus Varchar
,projectstatus Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,"Projectid" uuid
                 
               )
               AS $BODY$
                declare lvar_tenantid varchar[];
                declare lstr_usersid varchar;
               BEGIN
              /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/15/2026 23:23:11*/
               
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

				 Project.projectno
,Project.projectname
,Project.projectdescription
,Project.projectowner
,Project.projecttype
,Project.projectcategory
,Project.startdate
,Project.estimatedenddate
,Project.actualenddate
,Project.deadline
,Project.healthstatus
,Project.projectstatus

				 ,Project.createduser,Project.createddate,Project.modifieduser,Project.modifieddate
				,Project.tenantid 
                ,Project.Projectid
				 
			  FROM Project
			  WHERE
               (lvar_tenantid is null or COALESCE(cast(Project.tenantid as varchar),'') = Any(lvar_tenantid))
                 
			   AND Project.isdeleted=false
			  
		        AND (((pvar_searchterm is null) or COALESCE(Project.Projectid::varchar,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(Project.projectno,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(Project.projectname,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(Project.projectdescription,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(Project.teamname,'') ilike pvar_searchterm)) 
                limit pvar_pagesize offset pvar_pagenumber * pvar_pagesize;
			 

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

