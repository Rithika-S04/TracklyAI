 
			  
			  CREATE OR REPLACE FUNCTION  "get_all_Story"
              (
			  pvar_tenantid Varchar=null,
                pvar_searchterm character varying='',
                pvar_pagesize integer=50,
                pvar_pagenumber integer=0
         
              )
			 RETURNS TABLE(
                project uuid
,epic uuid
,requirement uuid
,storyno uuid
,storytitle Varchar
,storydescription text
,userstorystatement text
,storystatus Varchar
,storytype Varchar
,priority int
,storypoints int
,estimatedhours int
,duedate date
,startdate date
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,"Storyid" uuid
                 
               )
               AS $BODY$
                declare lvar_tenantid varchar[];
                declare lstr_usersid varchar;
               BEGIN
              /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:01:29*/
               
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

				 Story.project
,Story.epic
,Story.requirement
,Story.storyno
,Story.storytitle
,Story.storydescription
,Story.userstorystatement
,Story.storystatus
,Story.storytype
,Story.priority
,Story.storypoints
,Story.estimatedhours
,Story.duedate
,Story.startdate

				 ,Story.createduser,Story.createddate,Story.modifieduser,Story.modifieddate
				,Story.tenantid 
                ,Story.Storyid
				 
			  FROM Story
			  WHERE
               (lvar_tenantid is null or COALESCE(cast(Story.tenantid as varchar),'') = Any(lvar_tenantid))
                 
			   AND Story.isdeleted=false
			  
		        AND (((pvar_searchterm is null) or COALESCE(Story.Storyid::varchar,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(Story.storytitle,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(Story.storydescription,'') ilike pvar_searchterm) OR ((pvar_searchterm is null) or COALESCE(Story.userstorystatement,'') ilike pvar_searchterm)) 
                limit pvar_pagesize offset pvar_pagenumber * pvar_pagesize;
			 

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

