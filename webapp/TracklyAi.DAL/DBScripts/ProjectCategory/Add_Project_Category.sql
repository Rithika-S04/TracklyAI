
			  CREATE OR REPLACE FUNCTION  "Add_Project_Category"
			  (
				  pvar_ProjectCategoryid uuid
,
pvar_projectcategory Varchar(128)
,
pvar_projectcategorydescription Varchar(128)
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:00:08*/
		

			  
                                                                                    if pvar_ProjectCategoryid is null then
                                                                                    pvar_ProjectCategoryid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
			  IF "Check_Authorization"(pvar_createduser, 'ProjectCategory', 'create') THEN
			  pvar_returnMessage:='';
			  
                
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO ProjectCategory(
				 projectcategory
,projectcategorydescription

				 ,createduser
				 ,ProjectCategoryid
				 
                
			  )
			  VALUES (
 				 pvar_projectcategory
,pvar_projectcategorydescription

				 ,pvar_createduser
				 ,pvar_ProjectCategoryid
				 
                   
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
																,'Add_Project_Category'
																,'Authorization Failed Add_Project_Category'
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
						,'Add_Project_Category'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_Project_Category - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

