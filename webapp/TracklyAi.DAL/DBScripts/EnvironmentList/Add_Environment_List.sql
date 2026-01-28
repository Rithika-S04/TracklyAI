
			  CREATE OR REPLACE FUNCTION  "Add_Environment_List"
			  (
				  pvar_EnvironmentListid uuid
,
pvar_environment Varchar(128)
,
pvar_environmentdescription Varchar(256)
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:58:46*/
		

			  
                                                                                    if pvar_EnvironmentListid is null then
                                                                                    pvar_EnvironmentListid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
			  IF "Check_Authorization"(pvar_createduser, 'EnvironmentList', 'create') THEN
			  pvar_returnMessage:='';
			  
                
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO EnvironmentList(
				 environment
,environmentdescription

				 ,createduser
				 ,EnvironmentListid
				 
                
			  )
			  VALUES (
 				 pvar_environment
,pvar_environmentdescription

				 ,pvar_createduser
				 ,pvar_EnvironmentListid
				 
                   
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
																,'Add_Environment_List'
																,'Authorization Failed Add_Environment_List'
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
						,'Add_Environment_List'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_Environment_List - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

