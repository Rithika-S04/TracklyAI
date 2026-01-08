
			  CREATE OR REPLACE FUNCTION  "Add_Issues"
			  (
				  pvar_Bugid uuid
,pvar_tenantid uuid
,
pvar_issueno Varchar(256)
,
pvar_project  uuid
,
pvar_modules  uuid
,
pvar_modulename Varchar(128)
,
pvar_issuetitle Varchar(128)
,
pvar_issuedescription text
,
pvar_issuescreenshort Varchar(256)
,
pvar_issuetype  Varchar(1024)
,
pvar_reportedby  uuid
,
pvar_reporteddate date
,
pvar_istriagged Boolean
,
pvar_reviewstatus  Varchar(1024)
,
pvar_revieweddate date
,
pvar_testerstatus  Varchar(1024)
,
pvar_testercomment Varchar(256)
,
pvar_results Varchar(256)
,
pvar_testingcloseddate date
,pvar_applicationdetails json
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);lvar_curday_issueno Varchar(10);lvar_val_issueno int;
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:46:09*/
		

			  
                                                                                    if pvar_Bugid is null then
                                                                                    pvar_Bugid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
select cast(to_char(NOW(),'yyyy') as Varchar(4)) || RIGHT('00' ||cast(to_char(NOW(),'MM') as Varchar(2)),2) 
                                        || RIGHT('00' ||cast(to_char(NOW(),'dd') as Varchar(2)),2) INTO lvar_curday_issueno;
                                        select COALESCE(max(RIGHT(Bug.issueno,5)),'0') INTO lvar_val_issueno from
                                        Bug where substring(Bug.issueno,1,8) = lvar_curday_issueno and (Bug.issueno) NOT LIKE '%/%';
                                        lvar_val_issueno:=lvar_val_issueno + 1;
                                        pvar_issueno:= (lvar_curday_issueno||'-'|| cast(to_char(lvar_val_issueno,'fm00000') as Varchar(5)));

			  IF "Check_Authorization"(pvar_createduser, 'Bug', 'create') THEN
			  pvar_returnMessage:='';
			  IF EXISTS (SELECT * from Bug where upper(Bug.issueno::varchar) = upper(pvar_issueno::varchar) and Bug.tenantid=pvar_tenantid)
																THEN

																pvar_returnMessage := pvar_returnMessage||'Issue No Already Exists.';

																END IF;

              IF(pvar_issuetype is not null AND pvar_issuetype!='0' AND LENGTH(pvar_issuetype)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_issuetype, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='issuetype'
                                                                and entityname='Bug' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_issuetype, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'issuetype value is invalid';


                                                                END IF;
                                                            END IF;
IF(pvar_reviewstatus is not null AND pvar_reviewstatus!='0' AND LENGTH(pvar_reviewstatus)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_reviewstatus, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='reviewstatus'
                                                                and entityname='Bug' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_reviewstatus, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'reviewstatus value is invalid';


                                                                END IF;
                                                            END IF;
IF(pvar_testerstatus is not null AND pvar_testerstatus!='0' AND LENGTH(pvar_testerstatus)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_testerstatus, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='testerstatus'
                                                                and entityname='Bug' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_testerstatus, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'testerstatus value is invalid';


                                                                END IF;
                                                            END IF;
  
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO Bug(
				 issueno
,project
,modules
,modulename
,issuetitle
,issuedescription
,issuescreenshort
,issuetype
,reportedby
,reporteddate
,istriagged
,reviewstatus
,revieweddate
,testerstatus
,testercomment
,results
,testingcloseddate

				 ,createduser
				 ,Bugid
				 ,tenantid
                
			  )
			  VALUES (
 				 pvar_issueno
,pvar_project
,pvar_modules
,pvar_modulename
,pvar_issuetitle
,pvar_issuedescription
,pvar_issuescreenshort
,pvar_issuetype
,pvar_reportedby
,pvar_reporteddate
,pvar_istriagged
,pvar_reviewstatus
,pvar_revieweddate
,pvar_testerstatus
,pvar_testercomment
,pvar_results
,pvar_testingcloseddate

				 ,pvar_createduser
				 ,pvar_Bugid
				 ,pvar_tenantid
                   
			  );
			   
               

			  


			  
								
								
								INSERT INTO Bug_applicationdetails (
									Bugid
									,Bug_applicationdetailsid 
                                    ,record_order  
                                    ,action_date,action_by,action
    
									,url
,applicationusername
,password

									
                                
									)
									SELECT 
									pvar_Bugid
                                    ,gen_random_uuid()
                                    ,CAST(coalesce(j->>'record_order','0') as INT)
                                    ,NOW(),pvar_createduser,'Added' 
									,j->>'url' as url
,j->>'applicationusername' as applicationusername
,j->>'password' as password

									
                                    FROM json_array_elements(pvar_applicationdetails) as j;
									

					 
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
																,'Add_Issues'
																,'Authorization Failed Add_Issues'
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
						,'Add_Issues'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_Issues - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

