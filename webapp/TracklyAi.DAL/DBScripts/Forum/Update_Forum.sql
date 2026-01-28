
			  CREATE OR REPLACE FUNCTION  "Update_Forum"
			  (
				  pvar_Forumid uuid
,pvar_tenantid uuid
,
pvar_name Varchar(128)
,
pvar_description text
,
pvar_type  uuid
,
pvar_orderindex int
,
pvar_threadcount int
,
pvar_messagecount int

				  ,pvar_modifieduser  uuid  

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:00:51*/
			  IF "Check_Authorization"(pvar_modifieduser, 'Forum', 'edit') THEN


			  pvar_returnMessage:='';

			  if EXISTS (SELECT * from Forum where upper(Forum.name) = upper(pvar_name) and Forum.tenantid=pvar_tenantid  and Forum.Forumid <> pvar_Forumid)
																THEN

																  pvar_returnMessage := pvar_returnMessage||'Name Already Exists.';

																END IF;

                
			  IF(pvar_returnMessage='')
			  THEN
               
                    INSERT INTO Forum_history
SELECT *,NOW(),pvar_modifieduser::uuid,'Modified' FROM Forum
 WHERE Forumid= pvar_Forumid;

                    
                    UPDATE Forum SET
                    name=pvar_name
,description=pvar_description
,type=pvar_type
,orderindex=pvar_orderindex
,threadcount=pvar_threadcount
,messagecount=pvar_messagecount

                    
                    ,modifieduser=pvar_modifieduser,modifieddate=NOW()
                    WHERE Forumid=pvar_Forumid;

                    

                    


					
							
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
																,'Update_Forum'
																,'Authorization Failed Update_Forum'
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
						,'Update_Forum'
						,'update failed'
						);
                        pvar_returnMessage := 'Update_Forum - update failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

