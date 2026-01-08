
			  CREATE OR REPLACE FUNCTION  "Add_Project"
			  (
				  pvar_Projectid uuid
,pvar_tenantid uuid
,
pvar_projectname Varchar(128)
,
pvar_projectdescription text
,
pvar_projectowner  uuid
,
pvar_projecttype  uuid
,
pvar_projectcategory  uuid
,
pvar_startdate date
,
pvar_estimatedenddate date
,
pvar_actualenddate date
,
pvar_deadline date
,
pvar_healthstatus  Varchar(1024)
,
pvar_projectstatus  Varchar(1024)
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:45:19*/
		

			  
                                                                                    if pvar_Projectid is null then
                                                                                    pvar_Projectid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
			  IF "Check_Authorization"(pvar_createduser, 'Project', 'create') THEN
			  pvar_returnMessage:='';
			  
              IF(pvar_healthstatus is not null AND pvar_healthstatus!='0' AND LENGTH(pvar_healthstatus)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_healthstatus, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='healthstatus'
                                                                and entityname='Project' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_healthstatus, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'healthstatus value is invalid';


                                                                END IF;
                                                            END IF;
IF(pvar_projectstatus is not null AND pvar_projectstatus!='0' AND LENGTH(pvar_projectstatus)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_projectstatus, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='projectstatus'
                                                                and entityname='Project' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_projectstatus, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'projectstatus value is invalid';


                                                                END IF;
                                                            END IF;
  
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO Project(
				 projectname
,projectdescription
,projectowner
,projecttype
,projectcategory
,startdate
,estimatedenddate
,actualenddate
,deadline
,healthstatus
,projectstatus

				 ,createduser
				 ,Projectid
				 ,tenantid
                
			  )
			  VALUES (
 				 pvar_projectname
,pvar_projectdescription
,pvar_projectowner
,pvar_projecttype
,pvar_projectcategory
,pvar_startdate
,pvar_estimatedenddate
,pvar_actualenddate
,pvar_deadline
,pvar_healthstatus
,pvar_projectstatus

				 ,pvar_createduser
				 ,pvar_Projectid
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
																,'Add_Project'
																,'Authorization Failed Add_Project'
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
						,'Add_Project'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_Project - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

