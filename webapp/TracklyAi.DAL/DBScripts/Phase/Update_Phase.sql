
			  CREATE OR REPLACE FUNCTION  "Update_Phase"
			  (
				  pvar_Phaseid uuid
,pvar_tenantid uuid
,
pvar_project  uuid
,
pvar_phasename Varchar(128)
,
pvar_phasedescription text
,
pvar_phasestartdate date
,
pvar_phaseenddate date
,
pvar_phaseowner  uuid
,
pvar_priority  Varchar(1024)
,
pvar_status  Varchar(1024)

				  ,pvar_modifieduser  uuid  

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:48:04*/
			  IF "Check_Authorization"(pvar_modifieduser, 'Phase', 'edit') THEN


			  pvar_returnMessage:='';

			  if EXISTS (SELECT * from Phase where upper(Phase.phasename) = upper(pvar_phasename) and Phase.tenantid=pvar_tenantid  and Phase.Phaseid <> pvar_Phaseid)
																THEN

																  pvar_returnMessage := pvar_returnMessage||'Phase Name Already Exists.';

																END IF;

               IF(pvar_priority is not null AND pvar_priority!='0' AND LENGTH(pvar_priority)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_priority, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='priority'
                                                                and entityname='Phase' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_priority, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'priority value is invalid';


                                                                END IF;
                                                            END IF;
IF(pvar_status is not null AND pvar_status!='0' AND LENGTH(pvar_status)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_status, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='status'
                                                                and entityname='Phase' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_status, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'status value is invalid';


                                                                END IF;
                                                            END IF;
 
			  IF(pvar_returnMessage='')
			  THEN
               
                    INSERT INTO Phase_history
SELECT *,NOW(),pvar_modifieduser::uuid,'Modified' FROM Phase
 WHERE Phaseid= pvar_Phaseid;

                    
                    UPDATE Phase SET
                    project=pvar_project
,phasename=pvar_phasename
,phasedescription=pvar_phasedescription
,phasestartdate=pvar_phasestartdate
,phaseenddate=pvar_phaseenddate
,phaseowner=pvar_phaseowner
,priority=pvar_priority
,status=pvar_status

                    
                    ,modifieduser=pvar_modifieduser,modifieddate=NOW()
                    WHERE Phaseid=pvar_Phaseid;

                    

                    


					
							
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
																,'Update_Phase'
																,'Authorization Failed Update_Phase'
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
						,'Update_Phase'
						,'update failed'
						);
                        pvar_returnMessage := 'Update_Phase - update failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

