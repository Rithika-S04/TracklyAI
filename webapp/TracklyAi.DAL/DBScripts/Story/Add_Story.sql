
			  CREATE OR REPLACE FUNCTION  "Add_Story"
			  (
				  pvar_Storyid uuid
,pvar_tenantid uuid
,
pvar_project  uuid
,
pvar_epic  uuid
,
pvar_requirement  uuid
,
pvar_storyno uuid
,
pvar_storytitle Varchar(128)
,
pvar_storydescription text
,
pvar_userstorystatement text
,
pvar_storystatus  Varchar(1024)
,
pvar_storytype  Varchar(1024)
,
pvar_priority int
,
pvar_storypoints int
,
pvar_estimatedhours int
,
pvar_duedate date
,
pvar_startdate date
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:01:29*/
		

			  
                                                                                    if pvar_Storyid is null then
                                                                                    pvar_Storyid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
			  IF "Check_Authorization"(pvar_createduser, 'Story', 'create') THEN
			  pvar_returnMessage:='';
			  
              IF(pvar_storystatus is not null AND pvar_storystatus!='0' AND LENGTH(pvar_storystatus)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_storystatus, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='storystatus'
                                                                and entityname='Story' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_storystatus, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'storystatus value is invalid';


                                                                END IF;
                                                            END IF;
IF(pvar_storytype is not null AND pvar_storytype!='0' AND LENGTH(pvar_storytype)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_storytype, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='storytype'
                                                                and entityname='Story' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_storytype, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'storytype value is invalid';


                                                                END IF;
                                                            END IF;
  
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO Story(
				 project
,epic
,requirement
,storyno
,storytitle
,storydescription
,userstorystatement
,storystatus
,storytype
,priority
,storypoints
,estimatedhours
,duedate
,startdate

				 ,createduser
				 ,Storyid
				 ,tenantid
                
			  )
			  VALUES (
 				 pvar_project
,pvar_epic
,pvar_requirement
,pvar_storyno
,pvar_storytitle
,pvar_storydescription
,pvar_userstorystatement
,pvar_storystatus
,pvar_storytype
,pvar_priority
,pvar_storypoints
,pvar_estimatedhours
,pvar_duedate
,pvar_startdate

				 ,pvar_createduser
				 ,pvar_Storyid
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
																,'Add_Story'
																,'Authorization Failed Add_Story'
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
						,'Add_Story'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_Story - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

