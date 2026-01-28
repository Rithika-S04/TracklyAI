
			  CREATE OR REPLACE FUNCTION  "Update_Milestone"
			  (
				  pvar_Milestoneid uuid
,pvar_tenantid uuid
,
pvar_project  uuid
,
pvar_milestoneno Varchar(256)
,
pvar_milestonename Varchar(128)
,
pvar_milestonedescription text
,
pvar_milestonestartdate date
,
pvar_milestoneduedate date
,
pvar_assignedto Varchar(256)
,
pvar_priority  Varchar(1024)
,
pvar_milestonestatus  Varchar(1024)
,
pvar_milestoneattachment Varchar(256)

				  ,pvar_modifieduser  uuid  

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:00:24*/
			  IF "Check_Authorization"(pvar_modifieduser, 'Milestone', 'edit') THEN


			  pvar_returnMessage:='';

			  if EXISTS (SELECT * from Milestone where upper(Milestone.milestoneno) = upper(pvar_milestoneno) and Milestone.tenantid=pvar_tenantid  and Milestone.Milestoneid <> pvar_Milestoneid)
																THEN

																  pvar_returnMessage := pvar_returnMessage||'Milestone No Already Exists.';

																END IF;
if EXISTS (SELECT * from Milestone where upper(Milestone.milestonename) = upper(pvar_milestonename) and Milestone.tenantid=pvar_tenantid  and Milestone.Milestoneid <> pvar_Milestoneid)
																THEN

																  pvar_returnMessage := pvar_returnMessage||'Milestone Name Already Exists.';

																END IF;

               IF(pvar_assignedto is not null AND pvar_assignedto!='0' AND LENGTH(pvar_assignedto)>0)
                                                        THEN                        
                                                                if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_assignedto, ',') AS T1
                                                                    INNER JOIN (Select DISTINCT (CAST(users.username AS Varchar) || ' '|| CAST(users.userrole AS Varchar)) as lookupval from users) AS T2 on T1.T1 = T2.lookupval) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_assignedto, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || ' assignedto value is invalid';


                                                           END IF;
                                                           END IF;
IF(pvar_milestonestatus is not null AND pvar_milestonestatus!='0' AND LENGTH(pvar_milestonestatus)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_milestonestatus, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='milestonestatus'
                                                                and entityname='Milestone' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_milestonestatus, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'milestonestatus value is invalid';


                                                                END IF;
                                                            END IF;
IF(pvar_priority is not null AND pvar_priority!='0' AND LENGTH(pvar_priority)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_priority, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='priority'
                                                                and entityname='Milestone' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_priority, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'priority value is invalid';


                                                                END IF;
                                                            END IF;
 
			  IF(pvar_returnMessage='')
			  THEN
               
                    INSERT INTO Milestone_history
SELECT *,NOW(),pvar_modifieduser::uuid,'Modified' FROM Milestone
 WHERE Milestoneid= pvar_Milestoneid;

                    
                    UPDATE Milestone SET
                    project=pvar_project
,milestoneno=pvar_milestoneno
,milestonename=pvar_milestonename
,milestonedescription=pvar_milestonedescription
,milestonestartdate=pvar_milestonestartdate
,milestoneduedate=pvar_milestoneduedate
,assignedto=coalesce(pvar_assignedto,'')
,priority=pvar_priority
,milestonestatus=pvar_milestonestatus
,milestoneattachment=pvar_milestoneattachment

                    
                    ,modifieduser=pvar_modifieduser,modifieddate=NOW()
                    WHERE Milestoneid=pvar_Milestoneid;

                    

                    


					
							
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
																,'Update_Milestone'
																,'Authorization Failed Update_Milestone'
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
						,'Update_Milestone'
						,'update failed'
						);
                        pvar_returnMessage := 'Update_Milestone - update failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

