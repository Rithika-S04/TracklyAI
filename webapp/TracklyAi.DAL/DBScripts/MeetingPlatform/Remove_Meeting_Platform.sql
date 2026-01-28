
			  CREATE OR REPLACE FUNCTION  "Remove_Meeting_Platform"
			  (
				  pvar_MeetingPlatformid Varchar(50)
				  ,pvar_modifieduser  Varchar(50)
				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN
              /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:00:39*/
			  IF "Check_Authorization"(pvar_modifieduser::uuid, 'MeetingPlatform', 'delete') THEN
			  
            INSERT INTO MeetingPlatform_history
SELECT *,NOW(),pvar_modifieduser::uuid,'Deleted' FROM MeetingPlatform
 WHERE CAST(MeetingPlatformid AS VARCHAR)= pvar_MeetingPlatformid;

			 
			 UPDATE MeetingPlatform SET
													isdeleted=true ,modifieduser=CAST(pvar_modifieduser AS UUID),modifieddate=NOW()
													WHERE CAST(MeetingPlatform.MeetingPlatformid AS VARCHAR)=pvar_MeetingPlatformid;
					 
				  pvar_returnMessage := '201.1';
					 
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
																,'Remove_Meeting_Platform'
																,'Authorization Failed Remove_Meeting_Platform'
																,pvar_modifieduser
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
						,'Postgre Function Exception'
						,NOW()
						,'16'
						,'Remove_Meeting_Platform'
						,'user delete failed'
						);				 
					    pvar_returnMessage := 'user delete failed';*/
				  
			  
 			  END
              $BODY$
              LANGUAGE plpgsql;

