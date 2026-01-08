
			  CREATE OR REPLACE FUNCTION  "Add_Git"
			  (
				  pvar_Gitid uuid
,pvar_tenantid uuid
,
pvar_project  uuid
,
pvar_projectdescription text
,
pvar_status  Varchar(1024)
,
pvar_env  uuid
,
pvar_isactive Boolean
,
pvar_versioncontrolplatform  Varchar(1024)
,
pvar_isselfhosted Boolean
,
pvar_gitlabip Varchar(128)
,
pvar_gitlabserverpassword Varchar(128)
,
pvar_gitlabserverportnumber Varchar(128)
,
pvar_giturl Varchar(256)
,
pvar_gitusername Varchar(128)
,
pvar_gitauthtoken Varchar(128)
,
pvar_defaultbranchname Varchar(128)
,
pvar_isprivate Boolean
,
pvar_webhookurl Varchar(128)
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:46:17*/
		

			  
                                                                                    if pvar_Gitid is null then
                                                                                    pvar_Gitid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
			  IF "Check_Authorization"(pvar_createduser, 'Git', 'create') THEN
			  pvar_returnMessage:='';
			  
              IF(pvar_status is not null AND pvar_status!='0' AND LENGTH(pvar_status)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_status, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='status'
                                                                and entityname='Git' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_status, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'status value is invalid';


                                                                END IF;
                                                            END IF;
IF(pvar_versioncontrolplatform is not null AND pvar_versioncontrolplatform!='0' AND LENGTH(pvar_versioncontrolplatform)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_versioncontrolplatform, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='versioncontrolplatform'
                                                                and entityname='Git' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_versioncontrolplatform, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'versioncontrolplatform value is invalid';


                                                                END IF;
                                                            END IF;
  
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO Git(
				 project
,projectdescription
,status
,env
,isactive
,versioncontrolplatform
,isselfhosted
,gitlabip
,gitlabserverpassword
,gitlabserverportnumber
,giturl
,gitusername
,gitauthtoken
,defaultbranchname
,isprivate
,webhookurl

				 ,createduser
				 ,Gitid
				 ,tenantid
                
			  )
			  VALUES (
 				 pvar_project
,pvar_projectdescription
,pvar_status
,pvar_env
,pvar_isactive
,pvar_versioncontrolplatform
,pvar_isselfhosted
,pvar_gitlabip
,pvar_gitlabserverpassword
,pvar_gitlabserverportnumber
,pvar_giturl
,pvar_gitusername
,pvar_gitauthtoken
,pvar_defaultbranchname
,pvar_isprivate
,pvar_webhookurl

				 ,pvar_createduser
				 ,pvar_Gitid
				 ,pvar_tenantid
                   
			  );
			   
               

			  


			  
					 
			  pvar_returnMessage :='201.1';
               
              END IF;
			   

			  
																ELSE
																

															
																INSERT INTO system_logging
																(
																Log_code
																,system_logging_guid
																,log_application
																,log_date
																,log_level
																,log_logger
																,log_message
																,log_user_name
																)
																VALUES
																('401.1'
																,gen_random_uuid()
																,'Store Proc Authorization Check'
																,NOW()
																,'Critical'
																,'Add_Git'
																,'Authorization Failed Add_Git'
																,pvar_createduser
																);
																pvar_returnMessage := '401.1';
																
																END IF;
			  /*EXCEPTION WHEN OTHERS THEN
			 
						INSERT INTO system_logging
						(
						Log_code
						,system_logging_guid
						,log_application
						,log_date
						,log_level
						,log_logger
						,log_message
						)
						VALUES
						('16'
						,gen_random_uuid()
						,'Store Proc Exception'
						,NOW()
						,'16'
						,'Add_Git'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_Git - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

