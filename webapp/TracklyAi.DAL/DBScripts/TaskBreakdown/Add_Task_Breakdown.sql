
			  CREATE OR REPLACE FUNCTION  "Add_Task_Breakdown"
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
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);lvar_curday_breakdownno Varchar(10);lvar_val_breakdownno int;
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:47:30*/
		

			  
                                                                                    if pvar_TaskBreakdownid is null then
                                                                                    pvar_TaskBreakdownid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
select cast(to_char(NOW(),'yyyy') as Varchar(4)) || RIGHT('00' ||cast(to_char(NOW(),'MM') as Varchar(2)),2) 
                                        || RIGHT('00' ||cast(to_char(NOW(),'dd') as Varchar(2)),2) INTO lvar_curday_breakdownno;
                                        select COALESCE(max(RIGHT(TaskBreakdown.breakdownno,5)),'0') INTO lvar_val_breakdownno from
                                        TaskBreakdown where substring(TaskBreakdown.breakdownno,1,8) = lvar_curday_breakdownno and (TaskBreakdown.breakdownno) NOT LIKE '%/%';
                                        lvar_val_breakdownno:=lvar_val_breakdownno + 1;
                                        pvar_breakdownno:= (lvar_curday_breakdownno||'-'|| cast(to_char(lvar_val_breakdownno,'fm00000') as Varchar(5)));

			  IF "Check_Authorization"(pvar_createduser, 'TaskBreakdown', 'create') THEN
			  pvar_returnMessage:='';
			  IF EXISTS (SELECT * from TaskBreakdown where upper(TaskBreakdown.breakdownno::varchar) = upper(pvar_breakdownno::varchar) and TaskBreakdown.tenantid=pvar_tenantid)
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
  
			  if(pvar_returnMessage='')
			  THEN

			  pvar_verifiedstatus:='Ready For Review';

			  INSERT INTO TaskBreakdown(
				 breakdownno
,taskdetails
,description
,attachment
,owner
,status
,totalestimatedhour
,verifiedstatus

				 ,createduser
				 ,TaskBreakdownid
				 ,tenantid
                
			  )
			  VALUES (
 				 pvar_breakdownno
,pvar_taskdetails
,pvar_description
,pvar_attachment
,pvar_owner
,pvar_status
,pvar_totalestimatedhour
,pvar_verifiedstatus

				 ,pvar_createduser
				 ,pvar_TaskBreakdownid
				 ,pvar_tenantid
                   
			  );
			   
               

			  


			  
								
								
								INSERT INTO TaskBreakdown_task (
									TaskBreakdownid
									,TaskBreakdown_taskid 
                                    ,record_order  
                                    ,action_date,action_by,action
    
									,estimatedhoursforthetask
,TaskBreakdown_breakdownandestimation

									
                                
									)
									SELECT 
									pvar_TaskBreakdownid
                                    ,gen_random_uuid()
                                    ,CAST(coalesce(j->>'record_order','0') as INT)
                                    ,NOW(),pvar_createduser,'Added' 
									,j->>'estimatedhoursforthetask' as estimatedhoursforthetask

									,CAST(j->>'breakdownandestimation' as JSONB)

                                    FROM json_array_elements(pvar_task) as j;
									

					 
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
																,'Add_Task_Breakdown'
																,'Authorization Failed Add_Task_Breakdown'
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
						,'Add_Task_Breakdown'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_Task_Breakdown - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

