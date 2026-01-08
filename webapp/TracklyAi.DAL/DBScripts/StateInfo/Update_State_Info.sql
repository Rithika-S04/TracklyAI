
			  CREATE OR REPLACE FUNCTION  "Update_State_Info"
			  (
				  pvar_StateInfoid uuid
,
pvar_country  uuid
,
pvar_statename Varchar(128)
,
pvar_statecode Varchar(128)

				  ,pvar_modifieduser  uuid  

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:46:48*/
			  IF "Check_Authorization"(pvar_modifieduser, 'StateInfo', 'edit') THEN


			  pvar_returnMessage:='';

			  
                
			  IF(pvar_returnMessage='')
			  THEN
               
                    INSERT INTO StateInfo_history
SELECT *,NOW(),pvar_modifieduser::uuid,'Modified' FROM StateInfo
 WHERE StateInfoid= pvar_StateInfoid;

                    
                    UPDATE StateInfo SET
                    country=pvar_country
,statename=pvar_statename
,statecode=pvar_statecode

                    
                    ,modifieduser=pvar_modifieduser,modifieddate=NOW()
                    WHERE StateInfoid=pvar_StateInfoid;

                    

                    


					
							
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
																,'Update_State_Info'
																,'Authorization Failed Update_State_Info'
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
						,'Update_State_Info'
						,'update failed'
						);
                        pvar_returnMessage := 'Update_State_Info - update failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

