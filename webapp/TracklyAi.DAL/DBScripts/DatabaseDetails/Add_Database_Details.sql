
			  CREATE OR REPLACE FUNCTION  "Add_Database_Details"
			  (
				  pvar_DatabaseDetailsid uuid
,pvar_tenantid uuid
,
pvar_project  uuid
,
pvar_projectdescription text
,
pvar_status  Varchar(1024)
,
pvar_environment  Varchar(1024)
,
pvar_databasetype  Varchar(1024)
,
pvar_isactive Boolean
,
pvar_databaseip Varchar(128)
,
pvar_password Varchar(128)
,
pvar_portnumber int
,
pvar_connectionstring Varchar(256)
,
pvar_verifiedstatus  Varchar(1024)
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:46:29*/
		

			  
                                                                                    if pvar_DatabaseDetailsid is null then
                                                                                    pvar_DatabaseDetailsid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
			  IF "Check_Authorization"(pvar_createduser, 'DatabaseDetails', 'create') THEN
			  pvar_returnMessage:='';
			  IF EXISTS (SELECT * from DatabaseDetails where upper(DatabaseDetails.project::varchar) = upper(pvar_project::varchar) and DatabaseDetails.tenantid=pvar_tenantid)
																THEN

																pvar_returnMessage := pvar_returnMessage||'Project Already Exists.';

																END IF;
IF EXISTS (SELECT * from DatabaseDetails where upper(DatabaseDetails.environment::varchar) = upper(pvar_environment::varchar) and DatabaseDetails.tenantid=pvar_tenantid)
																THEN

																pvar_returnMessage := pvar_returnMessage||'Environment Already Exists.';

																END IF;

              IF(pvar_databasetype is not null AND pvar_databasetype!='0' AND LENGTH(pvar_databasetype)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_databasetype, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='databasetype'
                                                                and entityname='DatabaseDetails' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_databasetype, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'databasetype value is invalid';


                                                                END IF;
                                                            END IF;
IF(pvar_environment is not null AND pvar_environment!='0' AND LENGTH(pvar_environment)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_environment, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='environment'
                                                                and entityname='DatabaseDetails' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_environment, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'environment value is invalid';


                                                                END IF;
                                                            END IF;
IF(pvar_status is not null AND pvar_status!='0' AND LENGTH(pvar_status)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_status, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='status'
                                                                and entityname='DatabaseDetails' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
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
                                                                and entityname='DatabaseDetails' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_verifiedstatus, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'verifiedstatus value is invalid';


                                                                END IF;
                                                            END IF;
  
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO DatabaseDetails(
				 project
,projectdescription
,status
,environment
,databasetype
,isactive
,databaseip
,password
,portnumber
,connectionstring
,verifiedstatus

				 ,createduser
				 ,DatabaseDetailsid
				 ,tenantid
                
			  )
			  VALUES (
 				 pvar_project
,pvar_projectdescription
,pvar_status
,pvar_environment
,pvar_databasetype
,pvar_isactive
,pvar_databaseip
,pvar_password
,pvar_portnumber
,pvar_connectionstring
,pvar_verifiedstatus

				 ,pvar_createduser
				 ,pvar_DatabaseDetailsid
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
																,'Add_Database_Details'
																,'Authorization Failed Add_Database_Details'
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
						,'Add_Database_Details'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_Database_Details - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

