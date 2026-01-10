
			  CREATE OR REPLACE FUNCTION  "Add_testimage"
			  (
				  pvar_testimageid uuid
,pvar_tenantid uuid
,
pvar_testany Varchar(256)
,
pvar_testimage Varchar(256)
,
pvar_testdocumet Varchar(256)
,
pvar_testaudio Varchar(256)
,
pvar_testvideo Varchar(256)
,
pvar_testcamere Varchar(256)
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/10/2026 06:39:53*/
		

			  
                                                                                    if pvar_testimageid is null then
                                                                                    pvar_testimageid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
			  IF "Check_Authorization"(pvar_createduser, 'testimage', 'create') THEN
			  pvar_returnMessage:='';
			  
                
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO testimage(
				 testany
,testimage
,testdocumet
,testaudio
,testvideo
,testcamere

				 ,createduser
				 ,testimageid
				 ,tenantid
                
			  )
			  VALUES (
 				 pvar_testany
,pvar_testimage
,pvar_testdocumet
,pvar_testaudio
,pvar_testvideo
,pvar_testcamere

				 ,pvar_createduser
				 ,pvar_testimageid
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
																,'Add_testimage'
																,'Authorization Failed Add_testimage'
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
						,'Add_testimage'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_testimage - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

