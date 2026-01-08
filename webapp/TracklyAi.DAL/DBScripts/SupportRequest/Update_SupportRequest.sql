
			  CREATE OR REPLACE FUNCTION  "Update_SupportRequest"
			  (
				  pvar_SupportRequestid uuid
,pvar_tenantid uuid
,
pvar_project  uuid
,
pvar_projectdescription text
,
pvar_status  Varchar(1024)
,
pvar_projectmodule  uuid
,
pvar_description Varchar(256)
,
pvar_supportno Varchar(256)
,
pvar_supporttitle Varchar(128)
,
pvar_supportdescription text
,
pvar_attachement Varchar(256)
,
pvar_severity  Varchar(1024)
,
pvar_raiseddate date

				  ,pvar_modifieduser  uuid  

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:45:54*/
			  IF "Check_Authorization"(pvar_modifieduser, 'SupportRequest', 'edit') THEN


			  pvar_returnMessage:='';

			  if EXISTS (SELECT * from SupportRequest where upper(SupportRequest.supportno) = upper(pvar_supportno) and SupportRequest.tenantid=pvar_tenantid  and SupportRequest.SupportRequestid <> pvar_SupportRequestid)
																THEN

																  pvar_returnMessage := pvar_returnMessage||'Support No Already Exists.';

																END IF;

               IF(pvar_severity is not null AND pvar_severity!='0' AND LENGTH(pvar_severity)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_severity, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='severity'
                                                                and entityname='SupportRequest' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_severity, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'severity value is invalid';


                                                                END IF;
                                                            END IF;
IF(pvar_status is not null AND pvar_status!='0' AND LENGTH(pvar_status)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_status, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='status'
                                                                and entityname='SupportRequest' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_status, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'status value is invalid';


                                                                END IF;
                                                            END IF;
 
			  IF(pvar_returnMessage='')
			  THEN
               
                    INSERT INTO SupportRequest_history
SELECT *,NOW(),pvar_modifieduser::uuid,'Modified' FROM SupportRequest
 WHERE SupportRequestid= pvar_SupportRequestid;

                    
                    UPDATE SupportRequest SET
                    project=pvar_project
,projectdescription=pvar_projectdescription
,status=pvar_status
,projectmodule=pvar_projectmodule
,description=pvar_description
,supportno=pvar_supportno
,supporttitle=pvar_supporttitle
,supportdescription=pvar_supportdescription
,attachement=pvar_attachement
,severity=pvar_severity
,raiseddate=pvar_raiseddate

                    
                    ,modifieduser=pvar_modifieduser,modifieddate=NOW()
                    WHERE SupportRequestid=pvar_SupportRequestid;

                    

                    


					
							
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
																,'Update_SupportRequest'
																,'Authorization Failed Update_SupportRequest'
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
						,'Update_SupportRequest'
						,'update failed'
						);
                        pvar_returnMessage := 'Update_SupportRequest - update failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

