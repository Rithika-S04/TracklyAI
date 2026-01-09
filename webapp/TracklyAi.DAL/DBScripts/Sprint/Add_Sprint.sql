
			  CREATE OR REPLACE FUNCTION  "Add_Sprint"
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
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);lvar_curday_sprintno Varchar(10);lvar_val_sprintno int;
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/09/2026 08:53:47*/
		

			  
                                                                                    if pvar_Sprintid is null then
                                                                                    pvar_Sprintid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
select cast(to_char(NOW(),'yyyy') as Varchar(4)) || RIGHT('00' ||cast(to_char(NOW(),'MM') as Varchar(2)),2) 
                                        || RIGHT('00' ||cast(to_char(NOW(),'dd') as Varchar(2)),2) INTO lvar_curday_sprintno;
                                        select COALESCE(max(RIGHT(Sprint.sprintno,5)),'0') INTO lvar_val_sprintno from
                                        Sprint where substring(Sprint.sprintno,1,8) = lvar_curday_sprintno and (Sprint.sprintno) NOT LIKE '%/%';
                                        lvar_val_sprintno:=lvar_val_sprintno + 1;
                                        pvar_sprintno:= (lvar_curday_sprintno||'-'|| cast(to_char(lvar_val_sprintno,'fm00000') as Varchar(5)));

			  IF "Check_Authorization"(pvar_createduser, 'Sprint', 'create') THEN
			  pvar_returnMessage:='';
			  IF EXISTS (SELECT * from Sprint where upper(Sprint.sprintno::varchar) = upper(pvar_sprintno::varchar) and Sprint.tenantid=pvar_tenantid)
																THEN

																pvar_returnMessage := pvar_returnMessage||'Sprint No Already Exists.';

																END IF;
IF EXISTS (SELECT * from Sprint where upper(Sprint.sprintname::varchar) = upper(pvar_sprintname::varchar) and Sprint.tenantid=pvar_tenantid)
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
  
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO Sprint(
				 project
,sprintno
,sprintname
,sprintstartdate
,sprintenddate
,sprintgoal
,sprintvelocity
,sprintstatus
,teammember
,retrospectivenote
,sprintreviewdate
,epic
,story
,task

				 ,createduser
				 ,Sprintid
				 ,tenantid
                
			  )
			  VALUES (
 				 pvar_project
,pvar_sprintno
,pvar_sprintname
,pvar_sprintstartdate
,pvar_sprintenddate
,pvar_sprintgoal
,pvar_sprintvelocity
,pvar_sprintstatus
,coalesce(pvar_teammember,'')
,pvar_retrospectivenote
,pvar_sprintreviewdate
,coalesce(pvar_epic,'')
,coalesce(pvar_story,'')
,coalesce(pvar_task,'')

				 ,pvar_createduser
				 ,pvar_Sprintid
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
																,'Add_Sprint'
																,'Authorization Failed Add_Sprint'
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
						,'Add_Sprint'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_Sprint - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

