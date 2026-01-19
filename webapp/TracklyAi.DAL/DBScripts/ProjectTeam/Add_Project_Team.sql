
			  CREATE OR REPLACE FUNCTION  "Add_Project_Team"
			  (
				  pvar_ProjectTeamid uuid
,pvar_tenantid uuid
,
pvar_project  uuid
,
pvar_teamname Varchar(128)
,
pvar_teammembername  uuid
,
pvar_teammemberstatus  Varchar(1024)
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/15/2026 23:10:19*/
		

			  
                                                                                    if pvar_ProjectTeamid is null then
                                                                                    pvar_ProjectTeamid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
			  IF "Check_Authorization"(pvar_createduser, 'ProjectTeam', 'create') THEN
			  pvar_returnMessage:='';
			  
              IF(pvar_teammemberstatus is not null AND pvar_teammemberstatus!='0' AND LENGTH(pvar_teammemberstatus)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_teammemberstatus, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='teammemberstatus'
                                                                and entityname='ProjectTeam' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_teammemberstatus, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'teammemberstatus value is invalid';


                                                                END IF;
                                                            END IF;
  
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO ProjectTeam(
				 project
,teamname
,teammembername
,teammemberstatus

				 ,createduser
				 ,ProjectTeamid
				 ,tenantid
                
			  )
			  VALUES (
 				 pvar_project
,pvar_teamname
,pvar_teammembername
,pvar_teammemberstatus

				 ,pvar_createduser
				 ,pvar_ProjectTeamid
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
																,'Add_Project_Team'
																,'Authorization Failed Add_Project_Team'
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
						,'Add_Project_Team'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_Project_Team - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

