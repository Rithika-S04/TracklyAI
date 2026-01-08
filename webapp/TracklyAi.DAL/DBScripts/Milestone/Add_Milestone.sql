
			  CREATE OR REPLACE FUNCTION  "Add_Milestone"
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
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);lvar_curday_milestoneno Varchar(10);lvar_val_milestoneno int;
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:47:35*/
		

			  
                                                                                    if pvar_Milestoneid is null then
                                                                                    pvar_Milestoneid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
select cast(to_char(NOW(),'yyyy') as Varchar(4)) || RIGHT('00' ||cast(to_char(NOW(),'MM') as Varchar(2)),2) 
                                        || RIGHT('00' ||cast(to_char(NOW(),'dd') as Varchar(2)),2) INTO lvar_curday_milestoneno;
                                        select COALESCE(max(RIGHT(Milestone.milestoneno,5)),'0') INTO lvar_val_milestoneno from
                                        Milestone where substring(Milestone.milestoneno,1,8) = lvar_curday_milestoneno and (Milestone.milestoneno) NOT LIKE '%/%';
                                        lvar_val_milestoneno:=lvar_val_milestoneno + 1;
                                        pvar_milestoneno:= (lvar_curday_milestoneno||'-'|| cast(to_char(lvar_val_milestoneno,'fm00000') as Varchar(5)));

			  IF "Check_Authorization"(pvar_createduser, 'Milestone', 'create') THEN
			  pvar_returnMessage:='';
			  IF EXISTS (SELECT * from Milestone where upper(Milestone.milestoneno::varchar) = upper(pvar_milestoneno::varchar) and Milestone.tenantid=pvar_tenantid)
																THEN

																pvar_returnMessage := pvar_returnMessage||'Milestone No Already Exists.';

																END IF;
IF EXISTS (SELECT * from Milestone where upper(Milestone.milestonename::varchar) = upper(pvar_milestonename::varchar) and Milestone.tenantid=pvar_tenantid)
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
  
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO Milestone(
				 project
,milestoneno
,milestonename
,milestonedescription
,milestonestartdate
,milestoneduedate
,assignedto
,priority
,milestonestatus
,milestoneattachment

				 ,createduser
				 ,Milestoneid
				 ,tenantid
                
			  )
			  VALUES (
 				 pvar_project
,pvar_milestoneno
,pvar_milestonename
,pvar_milestonedescription
,pvar_milestonestartdate
,pvar_milestoneduedate
,coalesce(pvar_assignedto,'')
,pvar_priority
,pvar_milestonestatus
,pvar_milestoneattachment

				 ,pvar_createduser
				 ,pvar_Milestoneid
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
																,'Add_Milestone'
																,'Authorization Failed Add_Milestone'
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
						,'Add_Milestone'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_Milestone - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

