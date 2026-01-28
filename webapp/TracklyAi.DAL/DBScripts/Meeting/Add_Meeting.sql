
			  CREATE OR REPLACE FUNCTION  "Add_Meeting"
			  (
				  pvar_Meetingid uuid
,pvar_tenantid uuid
,
pvar_meetingno Varchar(256)
,
pvar_meetingtitle Varchar(128)
,
pvar_meetingdescription text
,
pvar_meetingtype  uuid
,
pvar_project  uuid
,
pvar_client  uuid
,
pvar_milestone  uuid
,
pvar_scheduledstart Timestamp(3)
,
pvar_scheduledend Timestamp(3)
,
pvar_actualstart Timestamp(3)
,
pvar_actualend Timestamp(3)
,
pvar_durationminutes Varchar(256)
,
pvar_locationtype  Varchar(1024)
,
pvar_physicallocation Varchar(128)
,
pvar_virtualplatform  uuid
,
pvar_meetingurl Varchar(256)
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);lvar_curday_meetingno Varchar(10);lvar_val_meetingno int;
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:00:31*/
		

			  
                                                                                    if pvar_Meetingid is null then
                                                                                    pvar_Meetingid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
select cast(to_char(NOW(),'yyyy') as Varchar(4)) || RIGHT('00' ||cast(to_char(NOW(),'MM') as Varchar(2)),2) 
                                        || RIGHT('00' ||cast(to_char(NOW(),'dd') as Varchar(2)),2) INTO lvar_curday_meetingno;
                                        select COALESCE(max(RIGHT(Meeting.meetingno,5)),'0') INTO lvar_val_meetingno from
                                        Meeting where substring(Meeting.meetingno,1,8) = lvar_curday_meetingno and (Meeting.meetingno) NOT LIKE '%/%';
                                        lvar_val_meetingno:=lvar_val_meetingno + 1;
                                        pvar_meetingno:= (lvar_curday_meetingno||'-'|| cast(to_char(lvar_val_meetingno,'fm00000') as Varchar(5)));

			  IF "Check_Authorization"(pvar_createduser, 'Meeting', 'create') THEN
			  pvar_returnMessage:='';
			  IF EXISTS (SELECT * from Meeting where upper(Meeting.meetingno::varchar) = upper(pvar_meetingno::varchar) and Meeting.tenantid=pvar_tenantid)
																THEN

																pvar_returnMessage := pvar_returnMessage||'Meeting No Already Exists.';

																END IF;

              IF(pvar_locationtype is not null AND pvar_locationtype!='0' AND LENGTH(pvar_locationtype)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_locationtype, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='locationtype'
                                                                and entityname='Meeting' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_locationtype, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'locationtype value is invalid';


                                                                END IF;
                                                            END IF;
  
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO Meeting(
				 meetingno
,meetingtitle
,meetingdescription
,meetingtype
,project
,client
,milestone
,scheduledstart
,scheduledend
,actualstart
,actualend
,durationminutes
,locationtype
,physicallocation
,virtualplatform
,meetingurl

				 ,createduser
				 ,Meetingid
				 ,tenantid
                
			  )
			  VALUES (
 				 pvar_meetingno
,pvar_meetingtitle
,pvar_meetingdescription
,pvar_meetingtype
,pvar_project
,pvar_client
,pvar_milestone
,pvar_scheduledstart
,pvar_scheduledend
,pvar_actualstart
,pvar_actualend
,pvar_durationminutes
,pvar_locationtype
,pvar_physicallocation
,pvar_virtualplatform
,pvar_meetingurl

				 ,pvar_createduser
				 ,pvar_Meetingid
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
																,'Add_Meeting'
																,'Authorization Failed Add_Meeting'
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
						,'Add_Meeting'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_Meeting - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

