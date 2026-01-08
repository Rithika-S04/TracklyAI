
			  CREATE OR REPLACE FUNCTION  "Update_Git"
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

				  ,pvar_modifieduser  uuid  

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:46:17*/
			  IF "Check_Authorization"(pvar_modifieduser, 'Git', 'edit') THEN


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
 
			  IF(pvar_returnMessage='')
			  THEN
               
                    INSERT INTO Git_history
SELECT *,NOW(),pvar_modifieduser::uuid,'Modified' FROM Git
 WHERE Gitid= pvar_Gitid;

                    
                    UPDATE Git SET
                    project=pvar_project
,projectdescription=pvar_projectdescription
,status=pvar_status
,env=pvar_env
,isactive=pvar_isactive
,versioncontrolplatform=pvar_versioncontrolplatform
,isselfhosted=pvar_isselfhosted
,gitlabip=pvar_gitlabip
,gitlabserverpassword=pvar_gitlabserverpassword
,gitlabserverportnumber=pvar_gitlabserverportnumber
,giturl=pvar_giturl
,gitusername=pvar_gitusername
,gitauthtoken=pvar_gitauthtoken
,defaultbranchname=pvar_defaultbranchname
,isprivate=pvar_isprivate
,webhookurl=pvar_webhookurl

                    
                    ,modifieduser=pvar_modifieduser,modifieddate=NOW()
                    WHERE Gitid=pvar_Gitid;

                    

                    


					
							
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
																,'Update_Git'
																,'Authorization Failed Update_Git'
																,pvar_modifieduser
																);
																pvar_returnMessage = '401.1';
																
																END IF;

			  			 /* EXCEPTION WHEN OTHERS THEN
			 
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
						,'Postgre Function Exception'
						,NOW()
						,'16'
						,'Update_Git'
						,'update failed'
						);
                        pvar_returnMessage := 'Update_Git - update failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

