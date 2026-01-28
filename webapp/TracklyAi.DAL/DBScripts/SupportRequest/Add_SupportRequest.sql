
			  CREATE OR REPLACE FUNCTION  "Add_SupportRequest"
			  (
				  pvar_SupportRequestid uuid
,pvar_tenantid uuid
,
pvar_project  uuid
,
pvar_projectdescription text
,
pvar_status  Varchar(1024)
,
pvar_projectmodule  uuid
,
pvar_description Varchar(256)
,
pvar_supportno Varchar(256)
,
pvar_supporttitle Varchar(128)
,
pvar_supportdescription text
,
pvar_attachement Varchar(256)
,
pvar_severity  Varchar(1024)
,
pvar_raiseddate date
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);lvar_curday_supportno Varchar(10);lvar_val_supportno int;
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:58:35*/
		

			  
                                                                                    if pvar_SupportRequestid is null then
                                                                                    pvar_SupportRequestid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
select cast(to_char(NOW(),'yyyy') as Varchar(4)) || RIGHT('00' ||cast(to_char(NOW(),'MM') as Varchar(2)),2) 
                                        || RIGHT('00' ||cast(to_char(NOW(),'dd') as Varchar(2)),2) INTO lvar_curday_supportno;
                                        select COALESCE(max(RIGHT(SupportRequest.supportno,5)),'0') INTO lvar_val_supportno from
                                        SupportRequest where substring(SupportRequest.supportno,1,8) = lvar_curday_supportno and (SupportRequest.supportno) NOT LIKE '%/%';
                                        lvar_val_supportno:=lvar_val_supportno + 1;
                                        pvar_supportno:= (lvar_curday_supportno||'-'|| cast(to_char(lvar_val_supportno,'fm00000') as Varchar(5)));

			  IF "Check_Authorization"(pvar_createduser, 'SupportRequest', 'create') THEN
			  pvar_returnMessage:='';
			  IF EXISTS (SELECT * from SupportRequest where upper(SupportRequest.supportno::varchar) = upper(pvar_supportno::varchar) and SupportRequest.tenantid=pvar_tenantid)
																THEN

																pvar_returnMessage := pvar_returnMessage||'Support No Already Exists.';

																END IF;

              IF(pvar_severity is not null AND pvar_severity!='0' AND LENGTH(pvar_severity)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_severity, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='severity'
                                                                and entityname='SupportRequest' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_severity, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'severity value is invalid';


                                                                END IF;
                                                            END IF;
IF(pvar_status is not null AND pvar_status!='0' AND LENGTH(pvar_status)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_status, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='status'
                                                                and entityname='SupportRequest' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_status, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'status value is invalid';


                                                                END IF;
                                                            END IF;
  
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO SupportRequest(
				 project
,projectdescription
,status
,projectmodule
,description
,supportno
,supporttitle
,supportdescription
,attachement
,severity
,raiseddate

				 ,createduser
				 ,SupportRequestid
				 ,tenantid
                
			  )
			  VALUES (
 				 pvar_project
,pvar_projectdescription
,pvar_status
,pvar_projectmodule
,pvar_description
,pvar_supportno
,pvar_supporttitle
,pvar_supportdescription
,pvar_attachement
,pvar_severity
,pvar_raiseddate

				 ,pvar_createduser
				 ,pvar_SupportRequestid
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
																,'Add_SupportRequest'
																,'Authorization Failed Add_SupportRequest'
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
						,'Add_SupportRequest'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_SupportRequest - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

