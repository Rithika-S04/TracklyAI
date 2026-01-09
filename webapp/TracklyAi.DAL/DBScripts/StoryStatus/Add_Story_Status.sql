
			  CREATE OR REPLACE FUNCTION  "Add_Story_Status"
			  (
				  pvar_StoryStatusid uuid
,pvar_tenantid uuid
,
pvar_storystatus Varchar(128)
,
pvar_storydescription Varchar(256)
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/09/2026 07:10:29*/
		

			  
                                                                                    if pvar_StoryStatusid is null then
                                                                                    pvar_StoryStatusid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
			  IF "Check_Authorization"(pvar_createduser, 'StoryStatus', 'create') THEN
			  pvar_returnMessage:='';
			  
                
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO StoryStatus(
				 storystatus
,storydescription

				 ,createduser
				 ,StoryStatusid
				 ,tenantid
                
			  )
			  VALUES (
 				 pvar_storystatus
,pvar_storydescription

				 ,pvar_createduser
				 ,pvar_StoryStatusid
				 ,pvar_tenantid
                   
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
																,'Add_Story_Status'
																,'Authorization Failed Add_Story_Status'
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
						,'Add_Story_Status'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_Story_Status - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

