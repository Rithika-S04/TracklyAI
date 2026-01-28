
			  CREATE OR REPLACE FUNCTION  "Update_Meeting"
			  (
				  pvar_Meetingid uuid
,pvar_tenantid uuid
,
pvar_meetingno Varchar(256)
,
pvar_meetingtitle Varchar(128)
,
pvar_meetingdescription text
,
pvar_meetingtype  uuid
,
pvar_project  uuid
,
pvar_client  uuid
,
pvar_milestone  uuid
,
pvar_scheduledstart Timestamp(3)
,
pvar_scheduledend Timestamp(3)
,
pvar_actualstart Timestamp(3)
,
pvar_actualend Timestamp(3)
,
pvar_durationminutes Varchar(256)
,
pvar_locationtype  Varchar(1024)
,
pvar_physicallocation Varchar(128)
,
pvar_virtualplatform  uuid
,
pvar_meetingurl Varchar(256)

				  ,pvar_modifieduser  uuid  

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:00:31*/
			  IF "Check_Authorization"(pvar_modifieduser, 'Meeting', 'edit') THEN


			  pvar_returnMessage:='';

			  if EXISTS (SELECT * from Meeting where upper(Meeting.meetingno) = upper(pvar_meetingno) and Meeting.tenantid=pvar_tenantid  and Meeting.Meetingid <> pvar_Meetingid)
																THEN

																  pvar_returnMessage := pvar_returnMessage||'Meeting No Already Exists.';

																END IF;

               IF(pvar_locationtype is not null AND pvar_locationtype!='0' AND LENGTH(pvar_locationtype)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_locationtype, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='locationtype'
                                                                and entityname='Meeting' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_locationtype, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'locationtype value is invalid';


                                                                END IF;
                                                            END IF;
 
			  IF(pvar_returnMessage='')
			  THEN
               
                    INSERT INTO Meeting_history
SELECT *,NOW(),pvar_modifieduser::uuid,'Modified' FROM Meeting
 WHERE Meetingid= pvar_Meetingid;

                    
                    UPDATE Meeting SET
                    meetingno=pvar_meetingno
,meetingtitle=pvar_meetingtitle
,meetingdescription=pvar_meetingdescription
,meetingtype=pvar_meetingtype
,project=pvar_project
,client=pvar_client
,milestone=pvar_milestone
,scheduledstart=pvar_scheduledstart
,scheduledend=pvar_scheduledend
,actualstart=pvar_actualstart
,actualend=pvar_actualend
,durationminutes=pvar_durationminutes
,locationtype=pvar_locationtype
,physicallocation=pvar_physicallocation
,virtualplatform=pvar_virtualplatform
,meetingurl=pvar_meetingurl

                    
                    ,modifieduser=pvar_modifieduser,modifieddate=NOW()
                    WHERE Meetingid=pvar_Meetingid;

                    

                    


					
							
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
																,'Update_Meeting'
																,'Authorization Failed Update_Meeting'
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
						,'Update_Meeting'
						,'update failed'
						);
                        pvar_returnMessage := 'Update_Meeting - update failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

