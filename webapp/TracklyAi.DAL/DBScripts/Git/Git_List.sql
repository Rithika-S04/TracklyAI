
			  CREATE OR REPLACE FUNCTION  "Git_List"
              (pvar_tenantid Varchar
)
			  RETURNS TABLE(tenantid uuid
,_tenantName Varchar(128)
,Gitid uuid
,project uuid,project_master Varchar,projectdescription text,status Varchar,env uuid,env_master Varchar,isactive Boolean,versioncontrolplatform Varchar,isselfhosted Boolean,gitlabip Varchar,gitlabserverpassword Varchar,gitlabserverportnumber Varchar,giturl Varchar,gitusername Varchar,gitauthtoken Varchar,defaultbranchname Varchar,isprivate Boolean,webhookurl Varchar,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
)
			  AS $BODY$
              declare lvar_tenantid varchar[];declare lstr_usersid varchar;
              
			  BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:46:17*/
			  		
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
				Git.tenantid
,tenant.businessname as _tenantName
,Git.Gitid
,Git.project
,CAST(_Project.projectname AS VARCHAR) as project_master
,Git.projectdescription
,Git.status
,Git.env
,CAST(__EnvironmentList.environment AS VARCHAR) as env_master
,Git.isactive
,Git.versioncontrolplatform
,Git.isselfhosted
,Git.gitlabip
,Git.gitlabserverpassword
,Git.gitlabserverportnumber
,Git.giturl
,Git.gitusername
,Git.gitauthtoken
,Git.defaultbranchname
,Git.isprivate
,Git.webhookurl

				
				,Git.createduser,Git.createddate,Git.modifieduser,Git.modifieddate
				FROM  Git 
 LEFT OUTER JOIN tenant ON Git.tenantid=tenant.tenantid
LEFT OUTER JOIN Project _Project ON Git.project=_Project.Projectid
LEFT OUTER JOIN EnvironmentList __EnvironmentList ON Git.env=__EnvironmentList.EnvironmentListid

				WHERE (lvar_tenantid is null or COALESCE(cast(Git.tenantid as varchar), '') = Any(lvar_tenantid)) AND Git.isdeleted=false

				 ORDER BY Git.createddate DESC;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

