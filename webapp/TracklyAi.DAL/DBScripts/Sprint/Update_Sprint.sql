
			  CREATE OR REPLACE FUNCTION  "Update_Sprint"
			  (
				  pvar_Sprintid uuid
,pvar_tenantid uuid
,
pvar_project  uuid
,
pvar_sprintno Varchar(256)
,
pvar_sprintname Varchar(128)
,
pvar_sprintstartdate date
,
pvar_sprintenddate date
,
pvar_sprintgoal text
,
pvar_sprintvelocity int
,
pvar_sprintstatus  Varchar(1024)
,
pvar_teammember Varchar(256)
,
pvar_retrospectivenote text
,
pvar_sprintreviewdate date
,
pvar_epic Varchar(256)
,
pvar_story Varchar(256)
,
pvar_task Varchar(256)

				  ,pvar_modifieduser  uuid  

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:01:11*/
			  IF "Check_Authorization"(pvar_modifieduser, 'Sprint', 'edit') THEN


			  pvar_returnMessage:='';

			  if EXISTS (SELECT * from Sprint where upper(Sprint.sprintno) = upper(pvar_sprintno) and Sprint.tenantid=pvar_tenantid  and Sprint.Sprintid <> pvar_Sprintid)
																THEN

																  pvar_returnMessage := pvar_returnMessage||'Sprint No Already Exists.';

																END IF;
if EXISTS (SELECT * from Sprint where upper(Sprint.sprintname) = upper(pvar_sprintname) and Sprint.tenantid=pvar_tenantid  and Sprint.Sprintid <> pvar_Sprintid)
																THEN

																  pvar_returnMessage := pvar_returnMessage||'Sprint Name Already Exists.';

																END IF;

               IF(pvar_epic is not null AND pvar_epic!='0' AND LENGTH(pvar_epic)>0)
                                                        THEN                        
                                                                if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_epic, ',') AS T1
                                                                    INNER JOIN (Select DISTINCT (CAST(Epic.epicname AS Varchar) || ' '|| CAST(Epic.epicno AS Varchar)) as lookupval from Epic) AS T2 on T1.T1 = T2.lookupval) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_epic, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || ' epic value is invalid';


                                                           END IF;
                                                           END IF;
IF(pvar_sprintstatus is not null AND pvar_sprintstatus!='0' AND LENGTH(pvar_sprintstatus)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_sprintstatus, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='sprintstatus'
                                                                and entityname='Sprint' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_sprintstatus, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'sprintstatus value is invalid';


                                                                END IF;
                                                            END IF;
IF(pvar_story is not null AND pvar_story!='0' AND LENGTH(pvar_story)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                    FROM regexp_split_to_table(pvar_story, ',') AS T1
                                                                        INNER JOIN (Select DISTINCT Story.storyno from Story) AS T2 on T1.T1 = T2.storyno) AS int) <> CAST((SELECT Count(T1.T1)
                                                                    FROM regexp_split_to_table(pvar_story, ',')  AS T1) AS int))
                                                                    THEN
                                                                         pvar_returnMessage := pvar_returnMessage || ' story value is invalid';


                                                                    END IF;
                                                                    END IF;
IF(pvar_task is not null AND pvar_task!='0' AND LENGTH(pvar_task)>0)
                                                        THEN                        
                                                                if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_task, ',') AS T1
                                                                    INNER JOIN (Select DISTINCT (CAST(Task.taskname AS Varchar) || ' '|| CAST(Task.taskno AS Varchar)) as lookupval from Task) AS T2 on T1.T1 = T2.lookupval) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_task, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || ' task value is invalid';


                                                           END IF;
                                                           END IF;
IF(pvar_teammember is not null AND pvar_teammember!='0' AND LENGTH(pvar_teammember)>0)
                                                        THEN                        
                                                                if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_teammember, ',') AS T1
                                                                    INNER JOIN (Select DISTINCT (CAST(users.username AS Varchar) || ' '|| CAST(users.userrole AS Varchar)) as lookupval from users) AS T2 on T1.T1 = T2.lookupval) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_teammember, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || ' teammember value is invalid';


                                                           END IF;
                                                           END IF;
 
			  IF(pvar_returnMessage='')
			  THEN
               
                    INSERT INTO Sprint_history
SELECT *,NOW(),pvar_modifieduser::uuid,'Modified' FROM Sprint
 WHERE Sprintid= pvar_Sprintid;

                    
                    UPDATE Sprint SET
                    project=pvar_project
,sprintno=pvar_sprintno
,sprintname=pvar_sprintname
,sprintstartdate=pvar_sprintstartdate
,sprintenddate=pvar_sprintenddate
,sprintgoal=pvar_sprintgoal
,sprintvelocity=pvar_sprintvelocity
,sprintstatus=pvar_sprintstatus
,teammember=coalesce(pvar_teammember,'')
,retrospectivenote=pvar_retrospectivenote
,sprintreviewdate=pvar_sprintreviewdate
,epic=coalesce(pvar_epic,'')
,story=coalesce(pvar_story,'')
,task=coalesce(pvar_task,'')

                    
                    ,modifieduser=pvar_modifieduser,modifieddate=NOW()
                    WHERE Sprintid=pvar_Sprintid;

                    

                    


					
							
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
																,'Update_Sprint'
																,'Authorization Failed Update_Sprint'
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
						,'Update_Sprint'
						,'update failed'
						);
                        pvar_returnMessage := 'Update_Sprint - update failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

