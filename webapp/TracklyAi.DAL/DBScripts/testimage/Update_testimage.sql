
			  CREATE OR REPLACE FUNCTION  "Update_testimage"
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

				  ,pvar_modifieduser  uuid  

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/10/2026 06:39:53*/
			  IF "Check_Authorization"(pvar_modifieduser, 'testimage', 'edit') THEN


			  pvar_returnMessage:='';

			  
                
			  IF(pvar_returnMessage='')
			  THEN
               
                    INSERT INTO testimage_history
SELECT *,NOW(),pvar_modifieduser::uuid,'Modified' FROM testimage
 WHERE testimageid= pvar_testimageid;

                    
                    UPDATE testimage SET
                    testany=pvar_testany
,testimage=pvar_testimage
,testdocumet=pvar_testdocumet
,testaudio=pvar_testaudio
,testvideo=pvar_testvideo
,testcamere=pvar_testcamere

                    
                    ,modifieduser=pvar_modifieduser,modifieddate=NOW()
                    WHERE testimageid=pvar_testimageid;

                    

                    


					
							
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
																,'Update_testimage'
																,'Authorization Failed Update_testimage'
																,pvar_modifieduser
																);
																pvar_returnMessage = '401.1';
																
																END IF;

			  			 /* EXCEPTION WHEN OTHERS THEN
			 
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
						,'Update_testimage'
						,'update failed'
						);
                        pvar_returnMessage := 'Update_testimage - update failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

