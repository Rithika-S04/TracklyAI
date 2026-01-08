
			  CREATE OR REPLACE FUNCTION  "Update_Meeting_Type"
			  (
				  pvar_MeetingTypeid uuid
,
pvar_meetingtype Varchar(128)
,
pvar_meetingtypedescription Varchar(128)

				  ,pvar_modifieduser  uuid  

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:47:25*/
			  IF "Check_Authorization"(pvar_modifieduser, 'MeetingType', 'edit') THEN


			  pvar_returnMessage:='';

			  
                
			  IF(pvar_returnMessage='')
			  THEN
               
                    INSERT INTO MeetingType_history
SELECT *,NOW(),pvar_modifieduser::uuid,'Modified' FROM MeetingType
 WHERE MeetingTypeid= pvar_MeetingTypeid;

                    
                    UPDATE MeetingType SET
                    meetingtype=pvar_meetingtype
,meetingtypedescription=pvar_meetingtypedescription

                    
                    ,modifieduser=pvar_modifieduser,modifieddate=NOW()
                    WHERE MeetingTypeid=pvar_MeetingTypeid;

                    

                    


					
							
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
																,'Update_Meeting_Type'
																,'Authorization Failed Update_Meeting_Type'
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
						,'Update_Meeting_Type'
						,'update failed'
						);
                        pvar_returnMessage := 'Update_Meeting_Type - update failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

