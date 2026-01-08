 
			  
			  CREATE OR REPLACE FUNCTION  "get_all_Sprint"
              (
			  pvar_tenantid Varchar=null
              )
			 RETURNS TABLE(
                project uuid
,sprintname Varchar
,sprintstartdate date
,sprintenddate date
,sprintgoal text
,sprintvelocity int
,sprintstatus Varchar
,teammember Varchar
,retrospectivenote text
,sprintreviewdate date
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,"Sprintid" uuid
                 
               )
               AS $BODY$
                declare lvar_tenantid varchar[];
                declare lstr_usersid varchar;
               BEGIN
              /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:48:17*/
              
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


				
			    
                RETURN QUERY
			  SELECT 

				 Sprint.project
,Sprint.sprintname
,Sprint.sprintstartdate
,Sprint.sprintenddate
,Sprint.sprintgoal
,Sprint.sprintvelocity
,Sprint.sprintstatus
,Sprint.teammember
,Sprint.retrospectivenote
,Sprint.sprintreviewdate

				 ,Sprint.createduser,Sprint.createddate,Sprint.modifieduser,Sprint.modifieddate
				,Sprint.tenantid 
                ,Sprint.Sprintid
				 
			  FROM Sprint
			  WHERE
               (lvar_tenantid is null or COALESCE(cast(Sprint.tenantid as varchar),'') = Any(lvar_tenantid))
                 
			   AND Sprint.isdeleted=false
			  ;
			 

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

