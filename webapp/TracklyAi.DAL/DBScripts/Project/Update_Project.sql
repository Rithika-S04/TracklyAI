
			  CREATE OR REPLACE FUNCTION  "Update_Project"
			  (
				  pvar_Projectid uuid
,pvar_tenantid uuid
,
pvar_projectno Varchar(256)
,
pvar_projectname Varchar(128)
,
pvar_projectdescription text
,
pvar_projectowner  uuid
,
pvar_projecttype  uuid
,
pvar_projectcategory  uuid
,
pvar_startdate date
,
pvar_estimatedenddate date
,
pvar_actualenddate date
,
pvar_deadline date
,
pvar_healthstatus  Varchar(1024)
,
pvar_projectstatus  Varchar(1024)

				  ,pvar_modifieduser  uuid  

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/15/2026 23:23:11*/
			  IF "Check_Authorization"(pvar_modifieduser, 'Project', 'edit') THEN


			  pvar_returnMessage:='';

			  if EXISTS (SELECT * from Project where upper(Project.projectno) = upper(pvar_projectno) and Project.tenantid=pvar_tenantid  and Project.Projectid <> pvar_Projectid)
																THEN

																  pvar_returnMessage := pvar_returnMessage||'Project No Already Exists.';

																END IF;

               IF(pvar_healthstatus is not null AND pvar_healthstatus!='0' AND LENGTH(pvar_healthstatus)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_healthstatus, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='healthstatus'
                                                                and entityname='Project' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_healthstatus, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'healthstatus value is invalid';


                                                                END IF;
                                                            END IF;
IF(pvar_projectstatus is not null AND pvar_projectstatus!='0' AND LENGTH(pvar_projectstatus)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_projectstatus, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='projectstatus'
                                                                and entityname='Project' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_projectstatus, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'projectstatus value is invalid';


                                                                END IF;
                                                            END IF;
 
			  IF(pvar_returnMessage='')
			  THEN
               
                    INSERT INTO Project_history
SELECT *,NOW(),pvar_modifieduser::uuid,'Modified' FROM Project
 WHERE Projectid= pvar_Projectid;

                    
                    UPDATE Project SET
                    projectno=pvar_projectno
,projectname=pvar_projectname
,projectdescription=pvar_projectdescription
,projectowner=pvar_projectowner
,projecttype=pvar_projecttype
,projectcategory=pvar_projectcategory
,startdate=pvar_startdate
,estimatedenddate=pvar_estimatedenddate
,actualenddate=pvar_actualenddate
,deadline=pvar_deadline
,healthstatus=pvar_healthstatus
,projectstatus=pvar_projectstatus

                    
                    ,modifieduser=pvar_modifieduser,modifieddate=NOW()
                    WHERE Projectid=pvar_Projectid;

                    

                    


					
							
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
																,'Update_Project'
																,'Authorization Failed Update_Project'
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
						,'Update_Project'
						,'update failed'
						);
                        pvar_returnMessage := 'Update_Project - update failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

