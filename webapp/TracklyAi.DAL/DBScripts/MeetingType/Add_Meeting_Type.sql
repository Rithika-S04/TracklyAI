
			  CREATE OR REPLACE FUNCTION  "Add_Meeting_Type"
			  (
				  pvar_MeetingTypeid uuid
,
pvar_meetingtype Varchar(128)
,
pvar_meetingtypedescription Varchar(128)
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:47:25*/
		

			  
                                                                                    if pvar_MeetingTypeid is null then
                                                                                    pvar_MeetingTypeid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
			  IF "Check_Authorization"(pvar_createduser, 'MeetingType', 'create') THEN
			  pvar_returnMessage:='';
			  
                
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO MeetingType(
				 meetingtype
,meetingtypedescription

				 ,createduser
				 ,MeetingTypeid
				 
                
			  )
			  VALUES (
 				 pvar_meetingtype
,pvar_meetingtypedescription

				 ,pvar_createduser
				 ,pvar_MeetingTypeid
				 
                   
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
																,'Add_Meeting_Type'
																,'Authorization Failed Add_Meeting_Type'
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
						,'Add_Meeting_Type'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_Meeting_Type - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

