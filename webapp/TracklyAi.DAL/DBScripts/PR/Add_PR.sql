
			  CREATE OR REPLACE FUNCTION  "Add_PR"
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
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:58:40*/
		

			  
                                                                                    if pvar_PRid is null then
                                                                                    pvar_PRid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
			  IF "Check_Authorization"(pvar_createduser, 'PR', 'create') THEN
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
  
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO PR(
				 sourcebranch
,targetbranch
,title
,description
,assignee
,reviewer
,label
,mergecanstart
,scheduleddate
,commits
,changes
,reviewcomment
,mergedby

				 ,createduser
				 ,PRid
				 ,tenantid
                
			  )
			  VALUES (
 				 pvar_sourcebranch
,pvar_targetbranch
,pvar_title
,pvar_description
,pvar_assignee
,pvar_reviewer
,coalesce(pvar_label,'')
,pvar_mergecanstart
,pvar_scheduleddate
,pvar_commits
,pvar_changes
,pvar_reviewcomment
,pvar_mergedby

				 ,pvar_createduser
				 ,pvar_PRid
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
																,'Add_PR'
																,'Authorization Failed Add_PR'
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
						,'Add_PR'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_PR - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

