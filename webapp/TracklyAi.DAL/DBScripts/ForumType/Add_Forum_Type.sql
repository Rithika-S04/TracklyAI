
			  CREATE OR REPLACE FUNCTION  "Add_Forum_Type"
			  (
				  pvar_ForumTypeid uuid
,
pvar_forumtype Varchar(128)
,
pvar_forumdescription text
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:00:44*/
		

			  
                                                                                    if pvar_ForumTypeid is null then
                                                                                    pvar_ForumTypeid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
			  IF "Check_Authorization"(pvar_createduser, 'ForumType', 'create') THEN
			  pvar_returnMessage:='';
			  
                
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO ForumType(
				 forumtype
,forumdescription

				 ,createduser
				 ,ForumTypeid
				 
                
			  )
			  VALUES (
 				 pvar_forumtype
,pvar_forumdescription

				 ,pvar_createduser
				 ,pvar_ForumTypeid
				 
                   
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
																,'Add_Forum_Type'
																,'Authorization Failed Add_Forum_Type'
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
						,'Add_Forum_Type'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_Forum_Type - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

