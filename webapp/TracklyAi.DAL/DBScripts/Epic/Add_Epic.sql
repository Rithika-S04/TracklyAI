
			  CREATE OR REPLACE FUNCTION  "Add_Epic"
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
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);lvar_curday_epicno Varchar(10);lvar_val_epicno int;
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/09/2026 07:29:33*/
		

			  
                                                                                    if pvar_Epicid is null then
                                                                                    pvar_Epicid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
select cast(to_char(NOW(),'yyyy') as Varchar(4)) || RIGHT('00' ||cast(to_char(NOW(),'MM') as Varchar(2)),2) 
                                        || RIGHT('00' ||cast(to_char(NOW(),'dd') as Varchar(2)),2) INTO lvar_curday_epicno;
                                        select COALESCE(max(RIGHT(Epic.epicno,5)),'0') INTO lvar_val_epicno from
                                        Epic where substring(Epic.epicno,1,8) = lvar_curday_epicno and (Epic.epicno) NOT LIKE '%/%';
                                        lvar_val_epicno:=lvar_val_epicno + 1;
                                        pvar_epicno:= (lvar_curday_epicno||'-'|| cast(to_char(lvar_val_epicno,'fm00000') as Varchar(5)));

			  IF "Check_Authorization"(pvar_createduser, 'Epic', 'create') THEN
			  pvar_returnMessage:='';
			  IF EXISTS (SELECT * from Epic where upper(Epic.epicno::varchar) = upper(pvar_epicno::varchar) and Epic.tenantid=pvar_tenantid)
																THEN

																pvar_returnMessage := pvar_returnMessage||'Epic No Already Exists.';

																END IF;
IF EXISTS (SELECT * from Epic where upper(Epic.epicname::varchar) = upper(pvar_epicname::varchar) and Epic.tenantid=pvar_tenantid)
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
  
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO Epic(
				 project
,phase
,milestone
,requirement
,linkedrequirement
,epicno
,epicname
,epicdescription
,epicpriority
,epicstatus
,epicowner
,epicstartdate
,epicduedate

				 ,createduser
				 ,Epicid
				 ,tenantid
                
			  )
			  VALUES (
 				 pvar_project
,pvar_phase
,pvar_milestone
,pvar_requirement
,coalesce(pvar_linkedrequirement,'')
,pvar_epicno
,pvar_epicname
,pvar_epicdescription
,pvar_epicpriority
,pvar_epicstatus
,pvar_epicowner
,pvar_epicstartdate
,pvar_epicduedate

				 ,pvar_createduser
				 ,pvar_Epicid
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
																,'Add_Epic'
																,'Authorization Failed Add_Epic'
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
						,'Add_Epic'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_Epic - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

