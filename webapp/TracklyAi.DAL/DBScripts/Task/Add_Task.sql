
			  CREATE OR REPLACE FUNCTION  "Add_Task"
			  (
				  pvar_Taskid uuid
,pvar_tenantid uuid
,
pvar_project  uuid
,
pvar_story  uuid
,
pvar_taskno Varchar(256)
,
pvar_tasktype  Varchar(1024)
,
pvar_taskname Varchar(128)
,
pvar_taskdescription text
,
pvar_attachment Varchar(256)
,
pvar_owner  uuid
,
pvar_startdate date
,
pvar_duedate date
,
pvar_priority  Varchar(1024)
,
pvar_remindertype  Varchar(1024)
,
pvar_reminderwhen  Varchar(1024)
,
pvar_choosetime Varchar(256)
,
pvar_reminderdate Timestamp(3)
,
pvar_notifyuser Varchar(256)
,
pvar_checklistcount int
,
pvar_taskstatus  Varchar(1024)
,
pvar_linkedtask Varchar(256)
,
pvar_dependenttask Varchar(256)
,
pvar_dependencytype  Varchar(1024)
,pvar_bugdetails json
,pvar_supportdetails json
,pvar_checklist json
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);lvar_curday_taskno Varchar(10);lvar_val_taskno int;
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/15/2026 11:35:06*/
		

			  
                                                                                    if pvar_Taskid is null then
                                                                                    pvar_Taskid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
select cast(to_char(NOW(),'yyyy') as Varchar(4)) || RIGHT('00' ||cast(to_char(NOW(),'MM') as Varchar(2)),2) 
                                        || RIGHT('00' ||cast(to_char(NOW(),'dd') as Varchar(2)),2) INTO lvar_curday_taskno;
                                        select COALESCE(max(RIGHT(Task.taskno,5)),'0') INTO lvar_val_taskno from
                                        Task where substring(Task.taskno,1,8) = lvar_curday_taskno and (Task.taskno) NOT LIKE '%/%';
                                        lvar_val_taskno:=lvar_val_taskno + 1;
                                        pvar_taskno:= (lvar_curday_taskno||'-'|| cast(to_char(lvar_val_taskno,'fm00000') as Varchar(5)));

			  IF "Check_Authorization"(pvar_createduser, 'Task', 'create') THEN
			  pvar_returnMessage:='';
			  IF EXISTS (SELECT * from Task where upper(Task.taskno::varchar) = upper(pvar_taskno::varchar) and Task.tenantid=pvar_tenantid)
																THEN

																pvar_returnMessage := pvar_returnMessage||'Task No Already Exists.';

																END IF;

              IF(pvar_dependencytype is not null AND pvar_dependencytype!='0' AND LENGTH(pvar_dependencytype)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_dependencytype, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='dependencytype'
                                                                and entityname='Task' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_dependencytype, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'dependencytype value is invalid';


                                                                END IF;
                                                            END IF;
IF(pvar_dependenttask is not null AND pvar_dependenttask!='0' AND LENGTH(pvar_dependenttask)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                    FROM regexp_split_to_table(pvar_dependenttask, ',') AS T1
                                                                        INNER JOIN (Select DISTINCT Task.taskname from Task) AS T2 on T1.T1 = T2.taskname) AS int) <> CAST((SELECT Count(T1.T1)
                                                                    FROM regexp_split_to_table(pvar_dependenttask, ',')  AS T1) AS int))
                                                                    THEN
                                                                         pvar_returnMessage := pvar_returnMessage || ' dependenttask value is invalid';


                                                                    END IF;
                                                                    END IF;
IF(pvar_linkedtask is not null AND pvar_linkedtask!='0' AND LENGTH(pvar_linkedtask)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                    FROM regexp_split_to_table(pvar_linkedtask, ',') AS T1
                                                                        INNER JOIN (Select DISTINCT Task.taskname from Task) AS T2 on T1.T1 = T2.taskname) AS int) <> CAST((SELECT Count(T1.T1)
                                                                    FROM regexp_split_to_table(pvar_linkedtask, ',')  AS T1) AS int))
                                                                    THEN
                                                                         pvar_returnMessage := pvar_returnMessage || ' linkedtask value is invalid';


                                                                    END IF;
                                                                    END IF;
IF(pvar_notifyuser is not null AND pvar_notifyuser!='0' AND LENGTH(pvar_notifyuser)>0)
                                                        THEN                        
                                                                if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_notifyuser, ',') AS T1
                                                                    INNER JOIN (Select DISTINCT (CAST(users.username AS Varchar) || ' '|| CAST(users.userrole AS Varchar)) as lookupval from users) AS T2 on T1.T1 = T2.lookupval) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_notifyuser, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || ' notifyuser value is invalid';


                                                           END IF;
                                                           END IF;
IF(pvar_priority is not null AND pvar_priority!='0' AND LENGTH(pvar_priority)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_priority, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='priority'
                                                                and entityname='Task' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_priority, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'priority value is invalid';


                                                                END IF;
                                                            END IF;
IF(pvar_remindertype is not null AND pvar_remindertype!='0' AND LENGTH(pvar_remindertype)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_remindertype, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='remindertype'
                                                                and entityname='Task' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_remindertype, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'remindertype value is invalid';


                                                                END IF;
                                                            END IF;
IF(pvar_reminderwhen is not null AND pvar_reminderwhen!='0' AND LENGTH(pvar_reminderwhen)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_reminderwhen, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='reminderwhen'
                                                                and entityname='Task' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_reminderwhen, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'reminderwhen value is invalid';


                                                                END IF;
                                                            END IF;
IF(pvar_taskstatus is not null AND pvar_taskstatus!='0' AND LENGTH(pvar_taskstatus)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_taskstatus, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='taskstatus'
                                                                and entityname='Task' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_taskstatus, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'taskstatus value is invalid';


                                                                END IF;
                                                            END IF;
IF(pvar_tasktype is not null AND pvar_tasktype!='0' AND LENGTH(pvar_tasktype)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_tasktype, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='tasktype'
                                                                and entityname='Task' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_tasktype, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'tasktype value is invalid';


                                                                END IF;
                                                            END IF;
  
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO Task(
				 project
,story
,taskno
,tasktype
,taskname
,taskdescription
,attachment
,owner
,startdate
,duedate
,priority
,remindertype
,reminderwhen
,choosetime
,reminderdate
,notifyuser
,checklistcount
,taskstatus
,linkedtask
,dependenttask
,dependencytype

				 ,createduser
				 ,Taskid
				 ,tenantid
                
			  )
			  VALUES (
 				 pvar_project
,pvar_story
,pvar_taskno
,pvar_tasktype
,pvar_taskname
,pvar_taskdescription
,pvar_attachment
,pvar_owner
,pvar_startdate
,pvar_duedate
,pvar_priority
,pvar_remindertype
,pvar_reminderwhen
,pvar_choosetime
,pvar_reminderdate
,coalesce(pvar_notifyuser,'')
,pvar_checklistcount
,pvar_taskstatus
,coalesce(pvar_linkedtask,'')
,coalesce(pvar_dependenttask,'')
,pvar_dependencytype

				 ,pvar_createduser
				 ,pvar_Taskid
				 ,pvar_tenantid
                   
			  );
			   
               

			  


			  
								
								
								INSERT INTO Task_bugdetails (
									Taskid
									,Task_bugdetailsid 
                                    ,record_order  
                                    ,action_date,action_by,action
    
									,bug
,issuetitle
,issuedescription
,issuescreenshort
,issuetype
,reportedby
,istriagged
,reviewstatus

									
                                
									)
									SELECT 
									pvar_Taskid
                                    ,gen_random_uuid()
                                    ,CAST(coalesce(j->>'record_order','0') as INT)
                                    ,NOW(),pvar_createduser,'Added' 
									,CAST(j->>'bug' AS uuid) as bug
,j->>'issuetitle' as issuetitle
,j->>'issuedescription' as issuedescription
,j->>'issuescreenshort' as issuescreenshort
,j->>'issuetype' as issuetype
,CAST(j->>'reportedby' AS uuid) as reportedby
,CAST(j->>'istriagged' AS Boolean) as istriagged
,j->>'reviewstatus' as reviewstatus

									
                                    FROM json_array_elements(pvar_bugdetails) as j;
									

								
								
								INSERT INTO Task_supportdetails (
									Taskid
									,Task_supportdetailsid 
                                    ,record_order  
                                    ,action_date,action_by,action
    
									,support
,supporttitle
,project
,supportdescription
,attachement
,severity
,raiseddate

									
                                
									)
									SELECT 
									pvar_Taskid
                                    ,gen_random_uuid()
                                    ,CAST(coalesce(j->>'record_order','0') as INT)
                                    ,NOW(),pvar_createduser,'Added' 
									,CAST(j->>'support' AS uuid) as support
,j->>'supporttitle' as supporttitle
,CAST(j->>'project' AS uuid) as project
,j->>'supportdescription' as supportdescription
,j->>'attachement' as attachement
,j->>'severity' as severity
,CAST(j->>'raiseddate' AS date) as raiseddate

									
                                    FROM json_array_elements(pvar_supportdetails) as j;
									

								
								
								INSERT INTO Task_checklist (
									Taskid
									,Task_checklistid 
                                    ,record_order  
                                    ,action_date,action_by,action
    
									,checkliststatus
,checklistitem
,assignedto

									
                                
									)
									SELECT 
									pvar_Taskid
                                    ,gen_random_uuid()
                                    ,CAST(coalesce(j->>'record_order','0') as INT)
                                    ,NOW(),pvar_createduser,'Added' 
									,CAST(j->>'checkliststatus' AS Boolean) as checkliststatus
,j->>'checklistitem' as checklistitem
,CAST(j->>'assignedto' AS uuid) as assignedto

									
                                    FROM json_array_elements(pvar_checklist) as j;
									

					 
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
																,'Add_Task'
																,'Authorization Failed Add_Task'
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
						,'Add_Task'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_Task - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

