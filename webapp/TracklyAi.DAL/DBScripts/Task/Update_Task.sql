
			  CREATE OR REPLACE FUNCTION  "Update_Task"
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

				  ,pvar_modifieduser  uuid  

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 02/03/2026 06:10:38*/
			  IF "Check_Authorization"(pvar_modifieduser, 'Task', 'edit') THEN


			  pvar_returnMessage:='';

			  if EXISTS (SELECT * from Task where upper(Task.taskno) = upper(pvar_taskno) and Task.tenantid=pvar_tenantid  and Task.Taskid <> pvar_Taskid)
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
 
			  IF(pvar_returnMessage='')
			  THEN
               
                    INSERT INTO Task_history
SELECT *,NOW(),pvar_modifieduser::uuid,'Modified' FROM Task
 WHERE Taskid= pvar_Taskid;

                    
                    UPDATE Task SET
                    project=pvar_project
,story=pvar_story
,taskno=pvar_taskno
,tasktype=pvar_tasktype
,taskname=pvar_taskname
,taskdescription=pvar_taskdescription
,attachment=pvar_attachment
,owner=pvar_owner
,startdate=pvar_startdate
,duedate=pvar_duedate
,priority=pvar_priority
,remindertype=pvar_remindertype
,reminderwhen=pvar_reminderwhen
,choosetime=pvar_choosetime
,reminderdate=pvar_reminderdate
,notifyuser=coalesce(pvar_notifyuser,'')
,checklistcount=pvar_checklistcount
,taskstatus=pvar_taskstatus
,linkedtask=coalesce(pvar_linkedtask,'')
,dependenttask=coalesce(pvar_dependenttask,'')
,dependencytype=pvar_dependencytype

                    
                    ,modifieduser=pvar_modifieduser,modifieddate=NOW()
                    WHERE Taskid=pvar_Taskid;

                    

                    
							-- Inserts deleted data into a history.
                            INSERT INTO Task_bugdetails_history
                            (
                            Taskid
                            ,Task_bugdetailsid 
                            ,record_order  
                            ,bug
,issuetitle
,issuedescription
,issuescreenshort
,issuetype
,reportedby
,istriagged
,reviewstatus

                            ,action_date
                            ,action_by
                            ,action	
                            ) 
                            SELECT 
                            Taskid
                            ,Task_bugdetailsid 
                            ,record_order  
                            ,bug
,issuetitle
,issuedescription
,issuescreenshort
,issuetype
,reportedby
,istriagged
,reviewstatus

                            ,NOW()
                            ,pvar_modifieduser
                            ,'Deleted'
                            FROM Task_bugdetails 
                            WHERE Task_bugdetailsid IN (
                            Select Task_bugdetailsid from Task_bugdetails
                            where Task_bugdetailsid not in (
                            SELECT 
                            CAST(coalesce(j->>'Task_bugdetailsid','00000000-0000-0000-0000-000000000000') as uuid) 
                            FROM json_array_elements(pvar_bugdetails) as j
                            ) AND Taskid=pvar_Taskid);

                                -- Mark Task_bugdetails data as deleted.
                                UPDATE Task_bugdetails 
                                set isdeleted=true
                                WHERE Task_bugdetailsid IN(
                                Select Task_bugdetailsid from Task_bugdetails
                                where Task_bugdetailsid not in (
                                SELECT 
                                CAST(coalesce(j->>'Task_bugdetailsid','00000000-0000-0000-0000-000000000000') as uuid)
                                FROM json_array_elements(pvar_bugdetails) as j
                                ) AND Taskid=pvar_Taskid);
	                                

                                -- Insert newly added items to Task_bugdetails
                                INSERT INTO Task_bugdetails(
                                Taskid
                                ,Task_bugdetailsid 
                                ,record_order  
                                ,bug
,issuetitle
,issuedescription
,issuescreenshort
,issuetype
,reportedby
,istriagged
,reviewstatus


                                ,action_date
                                ,action_by
                                ,action	
                                ) 
                                SELECT 
                                pvar_Taskid
                                ,gen_random_uuid()
                                ,CAST(coalesce(j->>'record_order','0') as INT)
                                 ,CAST(j->>'bug' AS uuid) as bug
,j->>'issuetitle' as issuetitle
,j->>'issuedescription' as issuedescription
,j->>'issuescreenshort' as issuescreenshort
,j->>'issuetype' as issuetype
,CAST(j->>'reportedby' AS uuid) as reportedby
,CAST(j->>'istriagged' AS Boolean) as istriagged
,j->>'reviewstatus' as reviewstatus


                                 ,NOW()
                                 ,pvar_modifieduser
                                ,'Added'
                                FROM json_array_elements(pvar_bugdetails) as j
                                WHERE CAST(coalesce(j->>'Task_bugdetailsid','00000000-0000-0000-0000-000000000000') as uuid)='00000000-0000-0000-0000-000000000000';
                                        
                                -- INSERT UPDATED DATA INTO HISTORY
                                INSERT INTO Task_bugdetails_history(
                                Taskid
                                ,Task_bugdetailsid 
                                ,record_order  
                                ,bug
,issuetitle
,issuedescription
,issuescreenshort
,issuetype
,reportedby
,istriagged
,reviewstatus

                                ,action_date
                                ,action_by
                                ,action	)
                                SELECT 
                                r.Taskid
                                ,r.Task_bugdetailsid
                                ,r.record_order 
                                ,r.bug
,r.issuetitle
,r.issuedescription
,r.issuescreenshort
,r.issuetype
,r.reportedby
,r.istriagged
,r.reviewstatus

                                ,r.action_date
                                ,r.action_by
                                ,r.action
                                FROM json_array_elements(pvar_bugdetails) as j
                                JOIN Task_bugdetails AS r 
                                ON r.Task_bugdetailsid = CAST(j->>'Task_bugdetailsid' AS uuid) 
                                AND r.Taskid = pvar_Taskid
                                WHERE 
                                r.Task_bugdetailsid = CAST(j->>'Task_bugdetailsid' AS uuid)
                                AND r.Taskid = pvar_Taskid
                                AND 
                                (r.bug
,r.issuetitle
,r.issuedescription
,r.issuescreenshort
,r.issuetype
,r.reportedby
,r.istriagged
,r.reviewstatus
) 
                                IS 
                                DISTINCT FROM (
                                 CAST(j->>'bug' AS uuid)
,j->>'issuetitle'
,j->>'issuedescription'
,j->>'issuescreenshort'
,j->>'issuetype'
,CAST(j->>'reportedby' AS uuid)
,CAST(j->>'istriagged' AS Boolean)
,j->>'reviewstatus'

                                );


                                -- UPDATE DATA IN TRANSACTION
                                UPDATE Task_bugdetails AS r
                                SET 
                                record_order=CAST(coalesce(j->>'record_order','0') as INT)
                                ,bug=CAST(j->>'bug' AS uuid)
,issuetitle=j->>'issuetitle'
,issuedescription=j->>'issuedescription'
,issuescreenshort=j->>'issuescreenshort'
,issuetype=j->>'issuetype'
,reportedby=CAST(j->>'reportedby' AS uuid)
,istriagged=CAST(j->>'istriagged' AS Boolean)
,reviewstatus=j->>'reviewstatus'

								
                                ,action='updated'
                                ,action_date=NOW()
                                ,action_by=pvar_modifieduser
                                FROM json_array_elements(pvar_bugdetails) as j
                                WHERE 
                                r.Task_bugdetailsid = CAST(j->>'Task_bugdetailsid' AS uuid)
                                AND r.Taskid = pvar_Taskid
                                AND 
                                (r.bug
,r.issuetitle
,r.issuedescription
,r.issuescreenshort
,r.issuetype
,r.reportedby
,r.istriagged
,r.reviewstatus
) 
                                IS 
                                DISTINCT FROM (
                                CAST(j->>'bug' AS uuid)
,j->>'issuetitle'
,j->>'issuedescription'
,j->>'issuescreenshort'
,j->>'issuetype'
,CAST(j->>'reportedby' AS uuid)
,CAST(j->>'istriagged' AS Boolean)
,j->>'reviewstatus'

                                );

							-- Inserts deleted data into a history.
                            INSERT INTO Task_supportdetails_history
                            (
                            Taskid
                            ,Task_supportdetailsid 
                            ,record_order  
                            ,support
,supporttitle
,project
,supportdescription
,attachement
,severity
,raiseddate

                            ,action_date
                            ,action_by
                            ,action	
                            ) 
                            SELECT 
                            Taskid
                            ,Task_supportdetailsid 
                            ,record_order  
                            ,support
,supporttitle
,project
,supportdescription
,attachement
,severity
,raiseddate

                            ,NOW()
                            ,pvar_modifieduser
                            ,'Deleted'
                            FROM Task_supportdetails 
                            WHERE Task_supportdetailsid IN (
                            Select Task_supportdetailsid from Task_supportdetails
                            where Task_supportdetailsid not in (
                            SELECT 
                            CAST(coalesce(j->>'Task_supportdetailsid','00000000-0000-0000-0000-000000000000') as uuid) 
                            FROM json_array_elements(pvar_supportdetails) as j
                            ) AND Taskid=pvar_Taskid);

                                -- Mark Task_supportdetails data as deleted.
                                UPDATE Task_supportdetails 
                                set isdeleted=true
                                WHERE Task_supportdetailsid IN(
                                Select Task_supportdetailsid from Task_supportdetails
                                where Task_supportdetailsid not in (
                                SELECT 
                                CAST(coalesce(j->>'Task_supportdetailsid','00000000-0000-0000-0000-000000000000') as uuid)
                                FROM json_array_elements(pvar_supportdetails) as j
                                ) AND Taskid=pvar_Taskid);
	                                

                                -- Insert newly added items to Task_supportdetails
                                INSERT INTO Task_supportdetails(
                                Taskid
                                ,Task_supportdetailsid 
                                ,record_order  
                                ,support
,supporttitle
,project
,supportdescription
,attachement
,severity
,raiseddate


                                ,action_date
                                ,action_by
                                ,action	
                                ) 
                                SELECT 
                                pvar_Taskid
                                ,gen_random_uuid()
                                ,CAST(coalesce(j->>'record_order','0') as INT)
                                 ,CAST(j->>'support' AS uuid) as support
,j->>'supporttitle' as supporttitle
,CAST(j->>'project' AS uuid) as project
,j->>'supportdescription' as supportdescription
,j->>'attachement' as attachement
,j->>'severity' as severity
,CAST(j->>'raiseddate' AS date) as raiseddate


                                 ,NOW()
                                 ,pvar_modifieduser
                                ,'Added'
                                FROM json_array_elements(pvar_supportdetails) as j
                                WHERE CAST(coalesce(j->>'Task_supportdetailsid','00000000-0000-0000-0000-000000000000') as uuid)='00000000-0000-0000-0000-000000000000';
                                        
                                -- INSERT UPDATED DATA INTO HISTORY
                                INSERT INTO Task_supportdetails_history(
                                Taskid
                                ,Task_supportdetailsid 
                                ,record_order  
                                ,support
,supporttitle
,project
,supportdescription
,attachement
,severity
,raiseddate

                                ,action_date
                                ,action_by
                                ,action	)
                                SELECT 
                                r.Taskid
                                ,r.Task_supportdetailsid
                                ,r.record_order 
                                ,r.support
,r.supporttitle
,r.project
,r.supportdescription
,r.attachement
,r.severity
,r.raiseddate

                                ,r.action_date
                                ,r.action_by
                                ,r.action
                                FROM json_array_elements(pvar_supportdetails) as j
                                JOIN Task_supportdetails AS r 
                                ON r.Task_supportdetailsid = CAST(j->>'Task_supportdetailsid' AS uuid) 
                                AND r.Taskid = pvar_Taskid
                                WHERE 
                                r.Task_supportdetailsid = CAST(j->>'Task_supportdetailsid' AS uuid)
                                AND r.Taskid = pvar_Taskid
                                AND 
                                (r.support
,r.supporttitle
,r.project
,r.supportdescription
,r.attachement
,r.severity
,r.raiseddate
) 
                                IS 
                                DISTINCT FROM (
                                 CAST(j->>'support' AS uuid)
,j->>'supporttitle'
,CAST(j->>'project' AS uuid)
,j->>'supportdescription'
,j->>'attachement'
,j->>'severity'
,CAST(j->>'raiseddate' AS date)

                                );


                                -- UPDATE DATA IN TRANSACTION
                                UPDATE Task_supportdetails AS r
                                SET 
                                record_order=CAST(coalesce(j->>'record_order','0') as INT)
                                ,support=CAST(j->>'support' AS uuid)
,supporttitle=j->>'supporttitle'
,project=CAST(j->>'project' AS uuid)
,supportdescription=j->>'supportdescription'
,attachement=j->>'attachement'
,severity=j->>'severity'
,raiseddate=CAST(j->>'raiseddate' AS date)

								
                                ,action='updated'
                                ,action_date=NOW()
                                ,action_by=pvar_modifieduser
                                FROM json_array_elements(pvar_supportdetails) as j
                                WHERE 
                                r.Task_supportdetailsid = CAST(j->>'Task_supportdetailsid' AS uuid)
                                AND r.Taskid = pvar_Taskid
                                AND 
                                (r.support
,r.supporttitle
,r.project
,r.supportdescription
,r.attachement
,r.severity
,r.raiseddate
) 
                                IS 
                                DISTINCT FROM (
                                CAST(j->>'support' AS uuid)
,j->>'supporttitle'
,CAST(j->>'project' AS uuid)
,j->>'supportdescription'
,j->>'attachement'
,j->>'severity'
,CAST(j->>'raiseddate' AS date)

                                );

							-- Inserts deleted data into a history.
                            INSERT INTO Task_checklist_history
                            (
                            Taskid
                            ,Task_checklistid 
                            ,record_order  
                            ,checkliststatus
,checklistitem
,assignedto

                            ,action_date
                            ,action_by
                            ,action	
                            ) 
                            SELECT 
                            Taskid
                            ,Task_checklistid 
                            ,record_order  
                            ,checkliststatus
,checklistitem
,assignedto

                            ,NOW()
                            ,pvar_modifieduser
                            ,'Deleted'
                            FROM Task_checklist 
                            WHERE Task_checklistid IN (
                            Select Task_checklistid from Task_checklist
                            where Task_checklistid not in (
                            SELECT 
                            CAST(coalesce(j->>'Task_checklistid','00000000-0000-0000-0000-000000000000') as uuid) 
                            FROM json_array_elements(pvar_checklist) as j
                            ) AND Taskid=pvar_Taskid);

                                -- Mark Task_checklist data as deleted.
                                UPDATE Task_checklist 
                                set isdeleted=true
                                WHERE Task_checklistid IN(
                                Select Task_checklistid from Task_checklist
                                where Task_checklistid not in (
                                SELECT 
                                CAST(coalesce(j->>'Task_checklistid','00000000-0000-0000-0000-000000000000') as uuid)
                                FROM json_array_elements(pvar_checklist) as j
                                ) AND Taskid=pvar_Taskid);
	                                

                                -- Insert newly added items to Task_checklist
                                INSERT INTO Task_checklist(
                                Taskid
                                ,Task_checklistid 
                                ,record_order  
                                ,checkliststatus
,checklistitem
,assignedto


                                ,action_date
                                ,action_by
                                ,action	
                                ) 
                                SELECT 
                                pvar_Taskid
                                ,gen_random_uuid()
                                ,CAST(coalesce(j->>'record_order','0') as INT)
                                 ,CAST(j->>'checkliststatus' AS Boolean) as checkliststatus
,j->>'checklistitem' as checklistitem
,CAST(j->>'assignedto' AS uuid) as assignedto


                                 ,NOW()
                                 ,pvar_modifieduser
                                ,'Added'
                                FROM json_array_elements(pvar_checklist) as j
                                WHERE CAST(coalesce(j->>'Task_checklistid','00000000-0000-0000-0000-000000000000') as uuid)='00000000-0000-0000-0000-000000000000';
                                        
                                -- INSERT UPDATED DATA INTO HISTORY
                                INSERT INTO Task_checklist_history(
                                Taskid
                                ,Task_checklistid 
                                ,record_order  
                                ,checkliststatus
,checklistitem
,assignedto

                                ,action_date
                                ,action_by
                                ,action	)
                                SELECT 
                                r.Taskid
                                ,r.Task_checklistid
                                ,r.record_order 
                                ,r.checkliststatus
,r.checklistitem
,r.assignedto

                                ,r.action_date
                                ,r.action_by
                                ,r.action
                                FROM json_array_elements(pvar_checklist) as j
                                JOIN Task_checklist AS r 
                                ON r.Task_checklistid = CAST(j->>'Task_checklistid' AS uuid) 
                                AND r.Taskid = pvar_Taskid
                                WHERE 
                                r.Task_checklistid = CAST(j->>'Task_checklistid' AS uuid)
                                AND r.Taskid = pvar_Taskid
                                AND 
                                (r.checkliststatus
,r.checklistitem
,r.assignedto
) 
                                IS 
                                DISTINCT FROM (
                                 CAST(j->>'checkliststatus' AS Boolean)
,j->>'checklistitem'
,CAST(j->>'assignedto' AS uuid)

                                );


                                -- UPDATE DATA IN TRANSACTION
                                UPDATE Task_checklist AS r
                                SET 
                                record_order=CAST(coalesce(j->>'record_order','0') as INT)
                                ,checkliststatus=CAST(j->>'checkliststatus' AS Boolean)
,checklistitem=j->>'checklistitem'
,assignedto=CAST(j->>'assignedto' AS uuid)

								
                                ,action='updated'
                                ,action_date=NOW()
                                ,action_by=pvar_modifieduser
                                FROM json_array_elements(pvar_checklist) as j
                                WHERE 
                                r.Task_checklistid = CAST(j->>'Task_checklistid' AS uuid)
                                AND r.Taskid = pvar_Taskid
                                AND 
                                (r.checkliststatus
,r.checklistitem
,r.assignedto
) 
                                IS 
                                DISTINCT FROM (
                                CAST(j->>'checkliststatus' AS Boolean)
,j->>'checklistitem'
,CAST(j->>'assignedto' AS uuid)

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
																,'Update_Task'
																,'Authorization Failed Update_Task'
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
						,'Update_Task'
						,'update failed'
						);
                        pvar_returnMessage := 'Update_Task - update failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

