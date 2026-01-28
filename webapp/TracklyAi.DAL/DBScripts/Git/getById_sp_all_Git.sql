
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_Git"
              (
			  pvar_Gitid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"Gitid" uuid
,project Varchar
,projectdescription text
,status Varchar
,env Varchar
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

                
                
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:59:00*/
			  		 
              RETURN QUERY
			  SELECT  
				 Git.tenantid
,tenant.businessname as _tenantname
,Git.Gitid
,CAST(_Project.projectname AS VARCHAR) as project
,Git.projectdescription
,Git.status
,CAST(__EnvironmentList.environment AS VARCHAR) as env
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

			  WHERE CAST(Git.Gitid AS Varchar)=pvar_Gitid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

