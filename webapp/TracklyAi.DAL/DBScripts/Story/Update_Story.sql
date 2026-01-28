
			  CREATE OR REPLACE FUNCTION  "Update_Story"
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

				  ,pvar_modifieduser  uuid  

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:01:29*/
			  IF "Check_Authorization"(pvar_modifieduser, 'Story', 'edit') THEN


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
 
			  IF(pvar_returnMessage='')
			  THEN
               
                    INSERT INTO Story_history
SELECT *,NOW(),pvar_modifieduser::uuid,'Modified' FROM Story
 WHERE Storyid= pvar_Storyid;

                    
                    UPDATE Story SET
                    project=pvar_project
,epic=pvar_epic
,requirement=pvar_requirement
,storyno=pvar_storyno
,storytitle=pvar_storytitle
,storydescription=pvar_storydescription
,userstorystatement=pvar_userstorystatement
,storystatus=pvar_storystatus
,storytype=pvar_storytype
,priority=pvar_priority
,storypoints=pvar_storypoints
,estimatedhours=pvar_estimatedhours
,duedate=pvar_duedate
,startdate=pvar_startdate

                    
                    ,modifieduser=pvar_modifieduser,modifieddate=NOW()
                    WHERE Storyid=pvar_Storyid;

                    

                    


					
							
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
																,'Update_Story'
																,'Authorization Failed Update_Story'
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
						,'Update_Story'
						,'update failed'
						);
                        pvar_returnMessage := 'Update_Story - update failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

