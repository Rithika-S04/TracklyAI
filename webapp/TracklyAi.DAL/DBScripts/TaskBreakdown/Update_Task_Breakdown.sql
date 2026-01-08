
			  CREATE OR REPLACE FUNCTION  "Update_Task_Breakdown"
			  (
				  pvar_TaskBreakdownid uuid
,pvar_tenantid uuid
,
pvar_breakdownno Varchar(256)
,
pvar_taskdetails  uuid
,
pvar_description text
,
pvar_attachment Varchar(256)
,
pvar_owner  uuid
,
pvar_status  Varchar(1024)
,
pvar_totalestimatedhour Varchar(256)
,
pvar_verifiedstatus  Varchar(1024)
,pvar_task json

				  ,pvar_modifieduser  uuid  

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:47:30*/
			  IF "Check_Authorization"(pvar_modifieduser, 'TaskBreakdown', 'edit') THEN


			  pvar_returnMessage:='';

			  if EXISTS (SELECT * from TaskBreakdown where upper(TaskBreakdown.breakdownno) = upper(pvar_breakdownno) and TaskBreakdown.tenantid=pvar_tenantid  and TaskBreakdown.TaskBreakdownid <> pvar_TaskBreakdownid)
																THEN

																  pvar_returnMessage := pvar_returnMessage||'Breakdown No Already Exists.';

																END IF;

               IF(pvar_status is not null AND pvar_status!='0' AND LENGTH(pvar_status)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_status, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='status'
                                                                and entityname='TaskBreakdown' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_status, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'status value is invalid';


                                                                END IF;
                                                            END IF;
IF(pvar_verifiedstatus is not null AND pvar_verifiedstatus!='0' AND LENGTH(pvar_verifiedstatus)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_verifiedstatus, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='verifiedstatus'
                                                                and entityname='TaskBreakdown' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_verifiedstatus, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'verifiedstatus value is invalid';


                                                                END IF;
                                                            END IF;
 
			  IF(pvar_returnMessage='')
			  THEN
                IF EXISTS (
                SELECT 1
                FROM TaskBreakdown
                WHERE TaskBreakdownid = pvar_TaskBreakdownid
                  AND lower(coalesce(verifiedstatus,'')) IN ('approved','rejected')
            ) THEN
                pvar_returnMessage := 'Cannot update: Already Approved/Rejected';
                RETURN;
            END IF;
                    INSERT INTO TaskBreakdown_history
SELECT *,NOW(),pvar_modifieduser::uuid,'Modified' FROM TaskBreakdown
 WHERE TaskBreakdownid= pvar_TaskBreakdownid;

                    pvar_verifiedstatus:='Ready For Review';
                    UPDATE TaskBreakdown SET
                    breakdownno=pvar_breakdownno
,taskdetails=pvar_taskdetails
,description=pvar_description
,attachment=pvar_attachment
,owner=pvar_owner
,status=pvar_status
,totalestimatedhour=pvar_totalestimatedhour
,verifiedstatus=pvar_verifiedstatus

                    
                    ,modifieduser=pvar_modifieduser,modifieddate=NOW()
                    WHERE TaskBreakdownid=pvar_TaskBreakdownid;

                    

                    
							-- Inserts deleted data into a history.
                            INSERT INTO TaskBreakdown_task_history
                            (
                            TaskBreakdownid
                            ,TaskBreakdown_taskid 
                            ,record_order  
                            ,estimatedhoursforthetask
,TaskBreakdown_breakdownandestimation

                            ,action_date
                            ,action_by
                            ,action	
                            ) 
                            SELECT 
                            TaskBreakdownid
                            ,TaskBreakdown_taskid 
                            ,record_order  
                            ,estimatedhoursforthetask
,TaskBreakdown_breakdownandestimation

                            ,NOW()
                            ,pvar_modifieduser
                            ,'Deleted'
                            FROM TaskBreakdown_task 
                            WHERE TaskBreakdown_taskid IN (
                            Select TaskBreakdown_taskid from TaskBreakdown_task
                            where TaskBreakdown_taskid not in (
                            SELECT 
                            CAST(coalesce(j->>'TaskBreakdown_taskid','00000000-0000-0000-0000-000000000000') as uuid) 
                            FROM json_array_elements(pvar_task) as j
                            ) AND TaskBreakdownid=pvar_TaskBreakdownid);

                                -- Mark TaskBreakdown_task data as deleted.
                                UPDATE TaskBreakdown_task 
                                set isdeleted=true
                                WHERE TaskBreakdown_taskid IN(
                                Select TaskBreakdown_taskid from TaskBreakdown_task
                                where TaskBreakdown_taskid not in (
                                SELECT 
                                CAST(coalesce(j->>'TaskBreakdown_taskid','00000000-0000-0000-0000-000000000000') as uuid)
                                FROM json_array_elements(pvar_task) as j
                                ) AND TaskBreakdownid=pvar_TaskBreakdownid);
	                                

                                -- Insert newly added items to TaskBreakdown_task
                                INSERT INTO TaskBreakdown_task(
                                TaskBreakdownid
                                ,TaskBreakdown_taskid 
                                ,record_order  
                                ,estimatedhoursforthetask
,TaskBreakdown_breakdownandestimation


                                ,action_date
                                ,action_by
                                ,action	
                                ) 
                                SELECT 
                                pvar_TaskBreakdownid
                                ,gen_random_uuid()
                                ,CAST(coalesce(j->>'record_order','0') as INT)
                                 ,j->>'estimatedhoursforthetask' as estimatedhoursforthetask

,CAST(j->>'breakdownandestimation' as JSONB)

                                 ,NOW()
                                 ,pvar_modifieduser
                                ,'Added'
                                FROM json_array_elements(pvar_task) as j
                                WHERE CAST(coalesce(j->>'TaskBreakdown_taskid','00000000-0000-0000-0000-000000000000') as uuid)='00000000-0000-0000-0000-000000000000';
                                        
                                -- INSERT UPDATED DATA INTO HISTORY
                                INSERT INTO TaskBreakdown_task_history(
                                TaskBreakdownid
                                ,TaskBreakdown_taskid 
                                ,record_order  
                                ,estimatedhoursforthetask
,TaskBreakdown_breakdownandestimation

                                ,action_date
                                ,action_by
                                ,action	)
                                SELECT 
                                r.TaskBreakdownid
                                ,r.TaskBreakdown_taskid
                                ,r.record_order 
                                ,r.estimatedhoursforthetask
,r.TaskBreakdown_breakdownandestimation

                                ,r.action_date
                                ,r.action_by
                                ,r.action
                                FROM json_array_elements(pvar_task) as j
                                JOIN TaskBreakdown_task AS r 
                                ON r.TaskBreakdown_taskid = CAST(j->>'TaskBreakdown_taskid' AS uuid) 
                                AND r.TaskBreakdownid = pvar_TaskBreakdownid
                                WHERE 
                                r.TaskBreakdown_taskid = CAST(j->>'TaskBreakdown_taskid' AS uuid)
                                AND r.TaskBreakdownid = pvar_TaskBreakdownid
                                AND 
                                (r.estimatedhoursforthetask
,r.TaskBreakdown_breakdownandestimation
) 
                                IS 
                                DISTINCT FROM (
                                 j->>'estimatedhoursforthetask'
,CAST(j->>'breakdownandestimation' as JSONB)

                                );


                                -- UPDATE DATA IN TRANSACTION
                                UPDATE TaskBreakdown_task AS r
                                SET 
                                record_order=CAST(coalesce(j->>'record_order','0') as INT)
                                ,estimatedhoursforthetask=j->>'estimatedhoursforthetask'

								,TaskBreakdown_breakdownandestimation=CAST(j->>'breakdownandestimation' as JSONB)

                                ,action='updated'
                                ,action_date=NOW()
                                ,action_by=pvar_modifieduser
                                FROM json_array_elements(pvar_task) as j
                                WHERE 
                                r.TaskBreakdown_taskid = CAST(j->>'TaskBreakdown_taskid' AS uuid)
                                AND r.TaskBreakdownid = pvar_TaskBreakdownid
                                AND 
                                (r.estimatedhoursforthetask
,r.TaskBreakdown_breakdownandestimation
) 
                                IS 
                                DISTINCT FROM (
                                j->>'estimatedhoursforthetask'
,CAST(j->>'breakdownandestimation' as JSONB)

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
																,'Update_Task_Breakdown'
																,'Authorization Failed Update_Task_Breakdown'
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
						,'Update_Task_Breakdown'
						,'update failed'
						);
                        pvar_returnMessage := 'Update_Task_Breakdown - update failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

