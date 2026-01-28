
			  CREATE OR REPLACE FUNCTION  "Add_Requirement"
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
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);lvar_curday_requirementno Varchar(10);lvar_val_requirementno int;
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:01:18*/
		

			  
                                                                                    if pvar_Requirementid is null then
                                                                                    pvar_Requirementid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
select cast(to_char(NOW(),'yyyy') as Varchar(4)) || RIGHT('00' ||cast(to_char(NOW(),'MM') as Varchar(2)),2) 
                                        || RIGHT('00' ||cast(to_char(NOW(),'dd') as Varchar(2)),2) INTO lvar_curday_requirementno;
                                        select COALESCE(max(RIGHT(Requirement.requirementno,5)),'0') INTO lvar_val_requirementno from
                                        Requirement where substring(Requirement.requirementno,1,8) = lvar_curday_requirementno and (Requirement.requirementno) NOT LIKE '%/%';
                                        lvar_val_requirementno:=lvar_val_requirementno + 1;
                                        pvar_requirementno:= (lvar_curday_requirementno||'-'|| cast(to_char(lvar_val_requirementno,'fm00000') as Varchar(5)));

			  IF "Check_Authorization"(pvar_createduser, 'Requirement', 'create') THEN
			  pvar_returnMessage:='';
			  IF EXISTS (SELECT * from Requirement where upper(Requirement.requirementno::varchar) = upper(pvar_requirementno::varchar) and Requirement.tenantid=pvar_tenantid)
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
  
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO Requirement(
				 project
,requirementno
,requirementtitle
,requirementtype
,requirementdescription
,detailedspecification
,linkedrequirement
,sourcetype
,sourcedetail
,submittedby
,submitteddate
,prioritylevel
,businessvalue
,businessimpact
,status
,scopein
,complexity
,estimatedefforthour
,stakeholder
,primarystakeholder
,businessowner
,technicalowner
,rishlevel
,riskdescription
,constraintsin
,assumptions
,attachment

				 ,createduser
				 ,Requirementid
				 ,tenantid
                
			  )
			  VALUES (
 				 pvar_project
,pvar_requirementno
,pvar_requirementtitle
,pvar_requirementtype
,pvar_requirementdescription
,pvar_detailedspecification
,coalesce(pvar_linkedrequirement,'')
,pvar_sourcetype
,pvar_sourcedetail
,pvar_submittedby
,pvar_submitteddate
,pvar_prioritylevel
,pvar_businessvalue
,pvar_businessimpact
,pvar_status
,pvar_scopein
,pvar_complexity
,pvar_estimatedefforthour
,coalesce(pvar_stakeholder,'')
,pvar_primarystakeholder
,pvar_businessowner
,pvar_technicalowner
,pvar_rishlevel
,pvar_riskdescription
,pvar_constraintsin
,pvar_assumptions
,pvar_attachment

				 ,pvar_createduser
				 ,pvar_Requirementid
				 ,pvar_tenantid
                   
			  );
			   
               

			  


			  
								
								
								INSERT INTO Requirement_referenceslink (
									Requirementid
									,Requirement_referenceslinkid 
                                    ,record_order  
                                    ,action_date,action_by,action
    
									,referencename
,url

									
                                
									)
									SELECT 
									pvar_Requirementid
                                    ,gen_random_uuid()
                                    ,CAST(coalesce(j->>'record_order','0') as INT)
                                    ,NOW(),pvar_createduser,'Added' 
									,j->>'referencename' as referencename
,j->>'url' as url

									
                                    FROM json_array_elements(pvar_referenceslink) as j;
									

					 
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
																,'Add_Requirement'
																,'Authorization Failed Add_Requirement'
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
						,'Add_Requirement'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_Requirement - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

