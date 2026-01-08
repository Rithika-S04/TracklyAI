
			  CREATE OR REPLACE FUNCTION  "Add_State_Info"
			  (
				  pvar_StateInfoid uuid
,
pvar_country  uuid
,
pvar_statename Varchar(128)
,
pvar_statecode Varchar(128)
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:46:48*/
		

			  
                                                                                    if pvar_StateInfoid is null then
                                                                                    pvar_StateInfoid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
			  IF "Check_Authorization"(pvar_createduser, 'StateInfo', 'create') THEN
			  pvar_returnMessage:='';
			  
                
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO StateInfo(
				 country
,statename
,statecode

				 ,createduser
				 ,StateInfoid
				 
                
			  )
			  VALUES (
 				 pvar_country
,pvar_statename
,pvar_statecode

				 ,pvar_createduser
				 ,pvar_StateInfoid
				 
                   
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
																,'Add_State_Info'
																,'Authorization Failed Add_State_Info'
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
						,'Add_State_Info'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_State_Info - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

