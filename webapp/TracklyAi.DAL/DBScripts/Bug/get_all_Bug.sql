 
			  
			  CREATE OR REPLACE FUNCTION  "get_all_Bug"
              (
			  pvar_tenantid Varchar=null,
                pvar_searchterm character varying='',
                pvar_pagesize integer=50,
                pvar_pagenumber integer=0
         
              )
			 RETURNS TABLE(
                issueno Varchar
,project uuid
,modules uuid
,modulename Varchar
,issuetitle Varchar
,issuedescription text
,issuescreenshort Varchar
,issuetype Varchar
,reportedby uuid
,reporteddate date
,istriagged Boolean
,reviewstatus Varchar
,revieweddate date
,testerstatus Varchar
,testercomment Varchar
,results Varchar
,testingcloseddate date
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,"Bugid" uuid
                 
               )
               AS $BODY$
                declare lvar_tenantid varchar[];
                declare lstr_usersid varchar;
               BEGIN
              /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:46:09*/
               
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

				 Bug.issueno
,Bug.project
,Bug.modules
,Bug.modulename
,Bug.issuetitle
,Bug.issuedescription
,Bug.issuescreenshort
,Bug.issuetype
,Bug.reportedby
,Bug.reporteddate
,COALESCE(Bug.istriagged,true) as istriagged
,Bug.reviewstatus
,Bug.revieweddate
,Bug.testerstatus
,Bug.testercomment
,Bug.results
,Bug.testingcloseddate

				 ,Bug.createduser,Bug.createddate,Bug.modifieduser,Bug.modifieddate
				,Bug.tenantid 
                ,Bug.Bugid
				 
			  FROM Bug
			  WHERE
               (lvar_tenantid is null or COALESCE(cast(Bug.tenantid as varchar),'') = Any(lvar_tenantid))
                 
			   AND Bug.isdeleted=false
			  
		        AND (((pvar_searchterm is null) or COALESCE(Bug.Bugid::varchar,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(Bug.issueno,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(Bug.modulename,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(Bug.issuetitle,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(Bug.issuedescription,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(Bug.testercomment,'') ilike pvar_searchterm)) 
                limit pvar_pagesize offset pvar_pagenumber * pvar_pagesize;
			 

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

