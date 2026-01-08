
			  CREATE OR REPLACE FUNCTION  "Update_Issues"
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

				  ,pvar_modifieduser  uuid  

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:46:09*/
			  IF "Check_Authorization"(pvar_modifieduser, 'Bug', 'edit') THEN


			  pvar_returnMessage:='';

			  if EXISTS (SELECT * from Bug where upper(Bug.issueno) = upper(pvar_issueno) and Bug.tenantid=pvar_tenantid  and Bug.Bugid <> pvar_Bugid)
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
 
			  IF(pvar_returnMessage='')
			  THEN
               
                    INSERT INTO Bug_history
SELECT *,NOW(),pvar_modifieduser::uuid,'Modified' FROM Bug
 WHERE Bugid= pvar_Bugid;

                    
                    UPDATE Bug SET
                    issueno=pvar_issueno
,project=pvar_project
,modules=pvar_modules
,modulename=pvar_modulename
,issuetitle=pvar_issuetitle
,issuedescription=pvar_issuedescription
,issuescreenshort=pvar_issuescreenshort
,issuetype=pvar_issuetype
,reportedby=pvar_reportedby
,reporteddate=pvar_reporteddate
,istriagged=pvar_istriagged
,reviewstatus=pvar_reviewstatus
,revieweddate=pvar_revieweddate
,testerstatus=pvar_testerstatus
,testercomment=pvar_testercomment
,results=pvar_results
,testingcloseddate=pvar_testingcloseddate

                    
                    ,modifieduser=pvar_modifieduser,modifieddate=NOW()
                    WHERE Bugid=pvar_Bugid;

                    

                    
							-- Inserts deleted data into a history.
                            INSERT INTO Bug_applicationdetails_history
                            (
                            Bugid
                            ,Bug_applicationdetailsid 
                            ,record_order  
                            ,url
,applicationusername
,password

                            ,action_date
                            ,action_by
                            ,action	
                            ) 
                            SELECT 
                            Bugid
                            ,Bug_applicationdetailsid 
                            ,record_order  
                            ,url
,applicationusername
,password

                            ,NOW()
                            ,pvar_modifieduser
                            ,'Deleted'
                            FROM Bug_applicationdetails 
                            WHERE Bug_applicationdetailsid IN (
                            Select Bug_applicationdetailsid from Bug_applicationdetails
                            where Bug_applicationdetailsid not in (
                            SELECT 
                            CAST(coalesce(j->>'Bug_applicationdetailsid','00000000-0000-0000-0000-000000000000') as uuid) 
                            FROM json_array_elements(pvar_applicationdetails) as j
                            ) AND Bugid=pvar_Bugid);

                                -- Mark Bug_applicationdetails data as deleted.
                                UPDATE Bug_applicationdetails 
                                set isdeleted=true
                                WHERE Bug_applicationdetailsid IN(
                                Select Bug_applicationdetailsid from Bug_applicationdetails
                                where Bug_applicationdetailsid not in (
                                SELECT 
                                CAST(coalesce(j->>'Bug_applicationdetailsid','00000000-0000-0000-0000-000000000000') as uuid)
                                FROM json_array_elements(pvar_applicationdetails) as j
                                ) AND Bugid=pvar_Bugid);
	                                

                                -- Insert newly added items to Bug_applicationdetails
                                INSERT INTO Bug_applicationdetails(
                                Bugid
                                ,Bug_applicationdetailsid 
                                ,record_order  
                                ,url
,applicationusername
,password


                                ,action_date
                                ,action_by
                                ,action	
                                ) 
                                SELECT 
                                pvar_Bugid
                                ,gen_random_uuid()
                                ,CAST(coalesce(j->>'record_order','0') as INT)
                                 ,j->>'url' as url
,j->>'applicationusername' as applicationusername
,j->>'password' as password


                                 ,NOW()
                                 ,pvar_modifieduser
                                ,'Added'
                                FROM json_array_elements(pvar_applicationdetails) as j
                                WHERE CAST(coalesce(j->>'Bug_applicationdetailsid','00000000-0000-0000-0000-000000000000') as uuid)='00000000-0000-0000-0000-000000000000';
                                        
                                -- INSERT UPDATED DATA INTO HISTORY
                                INSERT INTO Bug_applicationdetails_history(
                                Bugid
                                ,Bug_applicationdetailsid 
                                ,record_order  
                                ,url
,applicationusername
,password

                                ,action_date
                                ,action_by
                                ,action	)
                                SELECT 
                                r.Bugid
                                ,r.Bug_applicationdetailsid
                                ,r.record_order 
                                ,r.url
,r.applicationusername
,r.password

                                ,r.action_date
                                ,r.action_by
                                ,r.action
                                FROM json_array_elements(pvar_applicationdetails) as j
                                JOIN Bug_applicationdetails AS r 
                                ON r.Bug_applicationdetailsid = CAST(j->>'Bug_applicationdetailsid' AS uuid) 
                                AND r.Bugid = pvar_Bugid
                                WHERE 
                                r.Bug_applicationdetailsid = CAST(j->>'Bug_applicationdetailsid' AS uuid)
                                AND r.Bugid = pvar_Bugid
                                AND 
                                (r.url
,r.applicationusername
,r.password
) 
                                IS 
                                DISTINCT FROM (
                                 j->>'url'
,j->>'applicationusername'
,j->>'password'

                                );


                                -- UPDATE DATA IN TRANSACTION
                                UPDATE Bug_applicationdetails AS r
                                SET 
                                record_order=CAST(coalesce(j->>'record_order','0') as INT)
                                ,url=j->>'url'
,applicationusername=j->>'applicationusername'
,password=j->>'password'

								
                                ,action='updated'
                                ,action_date=NOW()
                                ,action_by=pvar_modifieduser
                                FROM json_array_elements(pvar_applicationdetails) as j
                                WHERE 
                                r.Bug_applicationdetailsid = CAST(j->>'Bug_applicationdetailsid' AS uuid)
                                AND r.Bugid = pvar_Bugid
                                AND 
                                (r.url
,r.applicationusername
,r.password
) 
                                IS 
                                DISTINCT FROM (
                                j->>'url'
,j->>'applicationusername'
,j->>'password'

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
																,'Update_Issues'
																,'Authorization Failed Update_Issues'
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
						,'Update_Issues'
						,'update failed'
						);
                        pvar_returnMessage := 'Update_Issues - update failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

