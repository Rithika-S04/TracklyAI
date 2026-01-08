
			  CREATE OR REPLACE FUNCTION  "Add_Forum"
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
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:47:58*/
		

			  
                                                                                    if pvar_Forumid is null then
                                                                                    pvar_Forumid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
			  IF "Check_Authorization"(pvar_createduser, 'Forum', 'create') THEN
			  pvar_returnMessage:='';
			  IF EXISTS (SELECT * from Forum where upper(Forum.name::varchar) = upper(pvar_name::varchar) and Forum.tenantid=pvar_tenantid)
																THEN

																pvar_returnMessage := pvar_returnMessage||'Name Already Exists.';

																END IF;

                
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO Forum(
				 name
,description
,type
,orderindex
,threadcount
,messagecount

				 ,createduser
				 ,Forumid
				 ,tenantid
                
			  )
			  VALUES (
 				 pvar_name
,pvar_description
,pvar_type
,pvar_orderindex
,pvar_threadcount
,pvar_messagecount

				 ,pvar_createduser
				 ,pvar_Forumid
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
																,'Add_Forum'
																,'Authorization Failed Add_Forum'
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
						,'Add_Forum'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_Forum - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

