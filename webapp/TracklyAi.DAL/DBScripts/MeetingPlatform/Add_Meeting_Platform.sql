
			  CREATE OR REPLACE FUNCTION  "Add_Meeting_Platform"
			  (
				  pvar_MeetingPlatformid uuid
,
pvar_platformname Varchar(128)
,
pvar_platformcode Varchar(128)
,
pvar_platformdescription text
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:47:48*/
		

			  
                                                                                    if pvar_MeetingPlatformid is null then
                                                                                    pvar_MeetingPlatformid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
			  IF "Check_Authorization"(pvar_createduser, 'MeetingPlatform', 'create') THEN
			  pvar_returnMessage:='';
			  
                
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO MeetingPlatform(
				 platformname
,platformcode
,platformdescription

				 ,createduser
				 ,MeetingPlatformid
				 
                
			  )
			  VALUES (
 				 pvar_platformname
,pvar_platformcode
,pvar_platformdescription

				 ,pvar_createduser
				 ,pvar_MeetingPlatformid
				 
                   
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
																,'Add_Meeting_Platform'
																,'Authorization Failed Add_Meeting_Platform'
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
						,'Add_Meeting_Platform'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_Meeting_Platform - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

