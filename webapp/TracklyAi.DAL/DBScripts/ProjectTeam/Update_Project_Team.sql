
			  CREATE OR REPLACE FUNCTION  "Update_Project_Team"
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

				  ,pvar_modifieduser  uuid  

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/15/2026 23:10:19*/
			  IF "Check_Authorization"(pvar_modifieduser, 'ProjectTeam', 'edit') THEN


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
 
			  IF(pvar_returnMessage='')
			  THEN
               
                    INSERT INTO ProjectTeam_history
SELECT *,NOW(),pvar_modifieduser::uuid,'Modified' FROM ProjectTeam
 WHERE ProjectTeamid= pvar_ProjectTeamid;

                    
                    UPDATE ProjectTeam SET
                    project=pvar_project
,teamname=pvar_teamname
,teammembername=pvar_teammembername
,teammemberstatus=pvar_teammemberstatus

                    
                    ,modifieduser=pvar_modifieduser,modifieddate=NOW()
                    WHERE ProjectTeamid=pvar_ProjectTeamid;

                    

                    


					
							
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
																,'Update_Project_Team'
																,'Authorization Failed Update_Project_Team'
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
						,'Update_Project_Team'
						,'update failed'
						);
                        pvar_returnMessage := 'Update_Project_Team - update failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

