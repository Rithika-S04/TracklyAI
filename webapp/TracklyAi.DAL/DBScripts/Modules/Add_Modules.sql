
			  CREATE OR REPLACE FUNCTION  "Add_Modules"
			  (
				  pvar_Modulesid uuid
,pvar_tenantid uuid
,
pvar_project  uuid
,
pvar_modulename Varchar(128)
,
pvar_moduledescription Varchar(256)
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:45:26*/
		

			  
                                                                                    if pvar_Modulesid is null then
                                                                                    pvar_Modulesid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
			  IF "Check_Authorization"(pvar_createduser, 'Modules', 'create') THEN
			  pvar_returnMessage:='';
			  
                
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO Modules(
				 project
,modulename
,moduledescription

				 ,createduser
				 ,Modulesid
				 ,tenantid
                
			  )
			  VALUES (
 				 pvar_project
,pvar_modulename
,pvar_moduledescription

				 ,pvar_createduser
				 ,pvar_Modulesid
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
																,'Add_Modules'
																,'Authorization Failed Add_Modules'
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
						,'Add_Modules'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_Modules - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

