
			  CREATE OR REPLACE FUNCTION  "Add_Medium"
			  (
				  pvar_Mediumid uuid
,
pvar_mediumname Varchar(128)
,
pvar_mediumcode Varchar(128)
,
pvar_mediumdescription Varchar(128)
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:47:04*/
		

			  
                                                                                    if pvar_Mediumid is null then
                                                                                    pvar_Mediumid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
			  IF "Check_Authorization"(pvar_createduser, 'Medium', 'create') THEN
			  pvar_returnMessage:='';
			  
                
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO Medium(
				 mediumname
,mediumcode
,mediumdescription

				 ,createduser
				 ,Mediumid
				 
                
			  )
			  VALUES (
 				 pvar_mediumname
,pvar_mediumcode
,pvar_mediumdescription

				 ,pvar_createduser
				 ,pvar_Mediumid
				 
                   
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
																,'Add_Medium'
																,'Authorization Failed Add_Medium'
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
						,'Add_Medium'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_Medium - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

