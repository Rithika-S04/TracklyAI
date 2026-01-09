
			  CREATE OR REPLACE FUNCTION  "Update_Epic"
			  (
				  pvar_Epicid uuid
,pvar_tenantid uuid
,
pvar_project  uuid
,
pvar_phase  uuid
,
pvar_milestone  uuid
,
pvar_requirement  uuid
,
pvar_linkedrequirement Varchar(256)
,
pvar_epicno Varchar(256)
,
pvar_epicname Varchar(128)
,
pvar_epicdescription text
,
pvar_epicpriority  Varchar(1024)
,
pvar_epicstatus  Varchar(1024)
,
pvar_epicowner  uuid
,
pvar_epicstartdate date
,
pvar_epicduedate date

				  ,pvar_modifieduser  uuid  

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/09/2026 07:29:33*/
			  IF "Check_Authorization"(pvar_modifieduser, 'Epic', 'edit') THEN


			  pvar_returnMessage:='';

			  if EXISTS (SELECT * from Epic where upper(Epic.epicno) = upper(pvar_epicno) and Epic.tenantid=pvar_tenantid  and Epic.Epicid <> pvar_Epicid)
																THEN

																  pvar_returnMessage := pvar_returnMessage||'Epic No Already Exists.';

																END IF;
if EXISTS (SELECT * from Epic where upper(Epic.epicname) = upper(pvar_epicname) and Epic.tenantid=pvar_tenantid  and Epic.Epicid <> pvar_Epicid)
																THEN

																  pvar_returnMessage := pvar_returnMessage||'Epic Name Already Exists.';

																END IF;

               IF(pvar_epicpriority is not null AND pvar_epicpriority!='0' AND LENGTH(pvar_epicpriority)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_epicpriority, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='epicpriority'
                                                                and entityname='Epic' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_epicpriority, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'epicpriority value is invalid';


                                                                END IF;
                                                            END IF;
IF(pvar_epicstatus is not null AND pvar_epicstatus!='0' AND LENGTH(pvar_epicstatus)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_epicstatus, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='epicstatus'
                                                                and entityname='Epic' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_epicstatus, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'epicstatus value is invalid';


                                                                END IF;
                                                            END IF;
IF(pvar_linkedrequirement is not null AND pvar_linkedrequirement!='0' AND LENGTH(pvar_linkedrequirement)>0)
                                                        THEN                        
                                                                if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_linkedrequirement, ',') AS T1
                                                                    INNER JOIN (Select DISTINCT (CAST(Requirement.requirementtitle AS Varchar) || ' '|| CAST(Requirement.requirementno AS Varchar)) as lookupval from Requirement) AS T2 on T1.T1 = T2.lookupval) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_linkedrequirement, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || ' linkedrequirement value is invalid';


                                                           END IF;
                                                           END IF;
 
			  IF(pvar_returnMessage='')
			  THEN
               
                    INSERT INTO Epic_history
SELECT *,NOW(),pvar_modifieduser::uuid,'Modified' FROM Epic
 WHERE Epicid= pvar_Epicid;

                    
                    UPDATE Epic SET
                    project=pvar_project
,phase=pvar_phase
,milestone=pvar_milestone
,requirement=pvar_requirement
,linkedrequirement=coalesce(pvar_linkedrequirement,'')
,epicno=pvar_epicno
,epicname=pvar_epicname
,epicdescription=pvar_epicdescription
,epicpriority=pvar_epicpriority
,epicstatus=pvar_epicstatus
,epicowner=pvar_epicowner
,epicstartdate=pvar_epicstartdate
,epicduedate=pvar_epicduedate

                    
                    ,modifieduser=pvar_modifieduser,modifieddate=NOW()
                    WHERE Epicid=pvar_Epicid;

                    

                    


					
							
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
																,'Update_Epic'
																,'Authorization Failed Update_Epic'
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
						,'Update_Epic'
						,'update failed'
						);
                        pvar_returnMessage := 'Update_Epic - update failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

