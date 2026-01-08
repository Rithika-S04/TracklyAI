
			  CREATE OR REPLACE FUNCTION  "Update_PR"
			  (
				  pvar_PRid uuid
,pvar_tenantid uuid
,
pvar_sourcebranch Varchar(128)
,
pvar_targetbranch Varchar(128)
,
pvar_title Varchar(128)
,
pvar_description text
,
pvar_assignee Varchar(128)
,
pvar_reviewer Varchar(128)
,
pvar_label Varchar(256)
,
pvar_mergecanstart  Varchar(1024)
,
pvar_scheduleddate Timestamp(3)
,
pvar_commits Varchar(128)
,
pvar_changes Varchar(128)
,
pvar_reviewcomment text
,
pvar_mergedby Varchar(128)

				  ,pvar_modifieduser  uuid  

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:45:58*/
			  IF "Check_Authorization"(pvar_modifieduser, 'PR', 'edit') THEN


			  pvar_returnMessage:='';

			  
               IF(pvar_label is not null AND pvar_label!='0' AND LENGTH(pvar_label)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_label, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='label'
                                                                and entityname='PR' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_label, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'label value is invalid';


                                                                END IF;
                                                            END IF;
IF(pvar_mergecanstart is not null AND pvar_mergecanstart!='0' AND LENGTH(pvar_mergecanstart)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_mergecanstart, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='mergecanstart'
                                                                and entityname='PR' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_mergecanstart, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'mergecanstart value is invalid';


                                                                END IF;
                                                            END IF;
 
			  IF(pvar_returnMessage='')
			  THEN
               
                    INSERT INTO PR_history
SELECT *,NOW(),pvar_modifieduser::uuid,'Modified' FROM PR
 WHERE PRid= pvar_PRid;

                    
                    UPDATE PR SET
                    sourcebranch=pvar_sourcebranch
,targetbranch=pvar_targetbranch
,title=pvar_title
,description=pvar_description
,assignee=pvar_assignee
,reviewer=pvar_reviewer
,label=coalesce(pvar_label,'')
,mergecanstart=pvar_mergecanstart
,scheduleddate=pvar_scheduleddate
,commits=pvar_commits
,changes=pvar_changes
,reviewcomment=pvar_reviewcomment
,mergedby=pvar_mergedby

                    
                    ,modifieduser=pvar_modifieduser,modifieddate=NOW()
                    WHERE PRid=pvar_PRid;

                    

                    


					
							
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
																,'Update_PR'
																,'Authorization Failed Update_PR'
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
						,'Update_PR'
						,'update failed'
						);
                        pvar_returnMessage := 'Update_PR - update failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

