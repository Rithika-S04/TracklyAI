 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_Git"
			  (
				  pvar_Gitid Varchar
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

                ,Gitid uuid
                
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:46:17*/
               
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
			  WHERE CAST(Git.Gitid AS Varchar)=pvar_Gitid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

