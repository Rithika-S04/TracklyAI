 
			  
			  CREATE OR REPLACE FUNCTION  "get_all_Git"
              (
			  pvar_tenantid Varchar=null
              )
			 RETURNS TABLE(
                project uuid
,projectdescription text
,status Varchar
,env uuid
,isactive Boolean
,versioncontrolplatform Varchar
,isselfhosted Boolean
,gitlabip Varchar
,gitlabserverpassword Varchar
,gitlabserverportnumber Varchar
,giturl Varchar
,gitusername Varchar
,gitauthtoken Varchar
,defaultbranchname Varchar
,isprivate Boolean
,webhookurl Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,"Gitid" uuid
                 
               )
               AS $BODY$
                declare lvar_tenantid varchar[];
                declare lstr_usersid varchar;
               BEGIN
              /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:59:00*/
              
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

				 Git.project
,Git.projectdescription
,Git.status
,Git.env
,COALESCE(Git.isactive,true) as isactive
,Git.versioncontrolplatform
,COALESCE(Git.isselfhosted,true) as isselfhosted
,Git.gitlabip
,Git.gitlabserverpassword
,Git.gitlabserverportnumber
,Git.giturl
,Git.gitusername
,Git.gitauthtoken
,Git.defaultbranchname
,COALESCE(Git.isprivate,true) as isprivate
,Git.webhookurl

				 ,Git.createduser,Git.createddate,Git.modifieduser,Git.modifieddate
				,Git.tenantid 
                ,Git.Gitid
				 
			  FROM Git
			  WHERE
               (lvar_tenantid is null or COALESCE(cast(Git.tenantid as varchar),'') = Any(lvar_tenantid))
                 
			   AND Git.isdeleted=false
			  ;
			 

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

