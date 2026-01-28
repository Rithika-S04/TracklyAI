
			  CREATE OR REPLACE FUNCTION  "Update_Requirement"
			  (
				  pvar_Requirementid uuid
,pvar_tenantid uuid
,
pvar_project  uuid
,
pvar_requirementno Varchar(256)
,
pvar_requirementtitle Varchar(128)
,
pvar_requirementtype  Varchar(1024)
,
pvar_requirementdescription text
,
pvar_detailedspecification text
,
pvar_linkedrequirement Varchar(256)
,
pvar_sourcetype  Varchar(1024)
,
pvar_sourcedetail Varchar(128)
,
pvar_submittedby  uuid
,
pvar_submitteddate Timestamp(3)
,
pvar_prioritylevel  Varchar(1024)
,
pvar_businessvalue int
,
pvar_businessimpact  Varchar(1024)
,
pvar_status  Varchar(1024)
,
pvar_scopein  Varchar(1024)
,
pvar_complexity  Varchar(1024)
,
pvar_estimatedefforthour int
,
pvar_stakeholder Varchar(256)
,
pvar_primarystakeholder  uuid
,
pvar_businessowner  uuid
,
pvar_technicalowner  uuid
,
pvar_rishlevel  Varchar(1024)
,
pvar_riskdescription Varchar(128)
,
pvar_constraintsin Varchar(128)
,
pvar_assumptions Varchar(128)
,
pvar_attachment Varchar(256)
,pvar_referenceslink json

				  ,pvar_modifieduser  uuid  

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:01:18*/
			  IF "Check_Authorization"(pvar_modifieduser, 'Requirement', 'edit') THEN


			  pvar_returnMessage:='';

			  if EXISTS (SELECT * from Requirement where upper(Requirement.requirementno) = upper(pvar_requirementno) and Requirement.tenantid=pvar_tenantid  and Requirement.Requirementid <> pvar_Requirementid)
																THEN

																  pvar_returnMessage := pvar_returnMessage||'Requirement No Already Exists.';

																END IF;

               IF(pvar_businessimpact is not null AND pvar_businessimpact!='0' AND LENGTH(pvar_businessimpact)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_businessimpact, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='businessimpact'
                                                                and entityname='Requirement' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_businessimpact, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'businessimpact value is invalid';


                                                                END IF;
                                                            END IF;
IF(pvar_complexity is not null AND pvar_complexity!='0' AND LENGTH(pvar_complexity)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_complexity, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='complexity'
                                                                and entityname='Requirement' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_complexity, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'complexity value is invalid';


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
IF(pvar_prioritylevel is not null AND pvar_prioritylevel!='0' AND LENGTH(pvar_prioritylevel)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_prioritylevel, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='prioritylevel'
                                                                and entityname='Requirement' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_prioritylevel, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'prioritylevel value is invalid';


                                                                END IF;
                                                            END IF;
IF(pvar_requirementtype is not null AND pvar_requirementtype!='0' AND LENGTH(pvar_requirementtype)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_requirementtype, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='requirementtype'
                                                                and entityname='Requirement' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_requirementtype, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'requirementtype value is invalid';


                                                                END IF;
                                                            END IF;
IF(pvar_rishlevel is not null AND pvar_rishlevel!='0' AND LENGTH(pvar_rishlevel)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_rishlevel, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='rishlevel'
                                                                and entityname='Requirement' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_rishlevel, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'rishlevel value is invalid';


                                                                END IF;
                                                            END IF;
IF(pvar_scopein is not null AND pvar_scopein!='0' AND LENGTH(pvar_scopein)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_scopein, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='scopein'
                                                                and entityname='Requirement' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_scopein, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'scopein value is invalid';


                                                                END IF;
                                                            END IF;
IF(pvar_sourcetype is not null AND pvar_sourcetype!='0' AND LENGTH(pvar_sourcetype)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_sourcetype, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='sourcetype'
                                                                and entityname='Requirement' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_sourcetype, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'sourcetype value is invalid';


                                                                END IF;
                                                            END IF;
IF(pvar_stakeholder is not null AND pvar_stakeholder!='0' AND LENGTH(pvar_stakeholder)>0)
                                                        THEN                        
                                                                if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_stakeholder, ',') AS T1
                                                                    INNER JOIN (Select DISTINCT (CAST(users.username AS Varchar) || ' '|| CAST(users.userrole AS Varchar)) as lookupval from users) AS T2 on T1.T1 = T2.lookupval) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_stakeholder, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || ' stakeholder value is invalid';


                                                           END IF;
                                                           END IF;
IF(pvar_status is not null AND pvar_status!='0' AND LENGTH(pvar_status)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_status, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='status'
                                                                and entityname='Requirement' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_status, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'status value is invalid';


                                                                END IF;
                                                            END IF;
 
			  IF(pvar_returnMessage='')
			  THEN
               
                    INSERT INTO Requirement_history
SELECT *,NOW(),pvar_modifieduser::uuid,'Modified' FROM Requirement
 WHERE Requirementid= pvar_Requirementid;

                    
                    UPDATE Requirement SET
                    project=pvar_project
,requirementno=pvar_requirementno
,requirementtitle=pvar_requirementtitle
,requirementtype=pvar_requirementtype
,requirementdescription=pvar_requirementdescription
,detailedspecification=pvar_detailedspecification
,linkedrequirement=coalesce(pvar_linkedrequirement,'')
,sourcetype=pvar_sourcetype
,sourcedetail=pvar_sourcedetail
,submittedby=pvar_submittedby
,submitteddate=pvar_submitteddate
,prioritylevel=pvar_prioritylevel
,businessvalue=pvar_businessvalue
,businessimpact=pvar_businessimpact
,status=pvar_status
,scopein=pvar_scopein
,complexity=pvar_complexity
,estimatedefforthour=pvar_estimatedefforthour
,stakeholder=coalesce(pvar_stakeholder,'')
,primarystakeholder=pvar_primarystakeholder
,businessowner=pvar_businessowner
,technicalowner=pvar_technicalowner
,rishlevel=pvar_rishlevel
,riskdescription=pvar_riskdescription
,constraintsin=pvar_constraintsin
,assumptions=pvar_assumptions
,attachment=pvar_attachment

                    
                    ,modifieduser=pvar_modifieduser,modifieddate=NOW()
                    WHERE Requirementid=pvar_Requirementid;

                    

                    
							-- Inserts deleted data into a history.
                            INSERT INTO Requirement_referenceslink_history
                            (
                            Requirementid
                            ,Requirement_referenceslinkid 
                            ,record_order  
                            ,referencename
,url

                            ,action_date
                            ,action_by
                            ,action	
                            ) 
                            SELECT 
                            Requirementid
                            ,Requirement_referenceslinkid 
                            ,record_order  
                            ,referencename
,url

                            ,NOW()
                            ,pvar_modifieduser
                            ,'Deleted'
                            FROM Requirement_referenceslink 
                            WHERE Requirement_referenceslinkid IN (
                            Select Requirement_referenceslinkid from Requirement_referenceslink
                            where Requirement_referenceslinkid not in (
                            SELECT 
                            CAST(coalesce(j->>'Requirement_referenceslinkid','00000000-0000-0000-0000-000000000000') as uuid) 
                            FROM json_array_elements(pvar_referenceslink) as j
                            ) AND Requirementid=pvar_Requirementid);

                                -- Mark Requirement_referenceslink data as deleted.
                                UPDATE Requirement_referenceslink 
                                set isdeleted=true
                                WHERE Requirement_referenceslinkid IN(
                                Select Requirement_referenceslinkid from Requirement_referenceslink
                                where Requirement_referenceslinkid not in (
                                SELECT 
                                CAST(coalesce(j->>'Requirement_referenceslinkid','00000000-0000-0000-0000-000000000000') as uuid)
                                FROM json_array_elements(pvar_referenceslink) as j
                                ) AND Requirementid=pvar_Requirementid);
	                                

                                -- Insert newly added items to Requirement_referenceslink
                                INSERT INTO Requirement_referenceslink(
                                Requirementid
                                ,Requirement_referenceslinkid 
                                ,record_order  
                                ,referencename
,url


                                ,action_date
                                ,action_by
                                ,action	
                                ) 
                                SELECT 
                                pvar_Requirementid
                                ,gen_random_uuid()
                                ,CAST(coalesce(j->>'record_order','0') as INT)
                                 ,j->>'referencename' as referencename
,j->>'url' as url


                                 ,NOW()
                                 ,pvar_modifieduser
                                ,'Added'
                                FROM json_array_elements(pvar_referenceslink) as j
                                WHERE CAST(coalesce(j->>'Requirement_referenceslinkid','00000000-0000-0000-0000-000000000000') as uuid)='00000000-0000-0000-0000-000000000000';
                                        
                                -- INSERT UPDATED DATA INTO HISTORY
                                INSERT INTO Requirement_referenceslink_history(
                                Requirementid
                                ,Requirement_referenceslinkid 
                                ,record_order  
                                ,referencename
,url

                                ,action_date
                                ,action_by
                                ,action	)
                                SELECT 
                                r.Requirementid
                                ,r.Requirement_referenceslinkid
                                ,r.record_order 
                                ,r.referencename
,r.url

                                ,r.action_date
                                ,r.action_by
                                ,r.action
                                FROM json_array_elements(pvar_referenceslink) as j
                                JOIN Requirement_referenceslink AS r 
                                ON r.Requirement_referenceslinkid = CAST(j->>'Requirement_referenceslinkid' AS uuid) 
                                AND r.Requirementid = pvar_Requirementid
                                WHERE 
                                r.Requirement_referenceslinkid = CAST(j->>'Requirement_referenceslinkid' AS uuid)
                                AND r.Requirementid = pvar_Requirementid
                                AND 
                                (r.referencename
,r.url
) 
                                IS 
                                DISTINCT FROM (
                                 j->>'referencename'
,j->>'url'

                                );


                                -- UPDATE DATA IN TRANSACTION
                                UPDATE Requirement_referenceslink AS r
                                SET 
                                record_order=CAST(coalesce(j->>'record_order','0') as INT)
                                ,referencename=j->>'referencename'
,url=j->>'url'

								
                                ,action='updated'
                                ,action_date=NOW()
                                ,action_by=pvar_modifieduser
                                FROM json_array_elements(pvar_referenceslink) as j
                                WHERE 
                                r.Requirement_referenceslinkid = CAST(j->>'Requirement_referenceslinkid' AS uuid)
                                AND r.Requirementid = pvar_Requirementid
                                AND 
                                (r.referencename
,r.url
) 
                                IS 
                                DISTINCT FROM (
                                j->>'referencename'
,j->>'url'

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
																,'Update_Requirement'
																,'Authorization Failed Update_Requirement'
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
						,'Update_Requirement'
						,'update failed'
						);
                        pvar_returnMessage := 'Update_Requirement - update failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

