
			  CREATE OR REPLACE FUNCTION  "Update_RCA"
			  (
				  pvar_RCAid uuid
,pvar_tenantid uuid
,
pvar_rcano Varchar(256)
,
pvar_task  uuid
,
pvar_preparedby  uuid
,
pvar_origintype Varchar(128)
,
pvar_phaseintroduced Varchar(128)
,
pvar_phasedetected Varchar(128)
,
pvar_defectdescription text
,
pvar_rootcausetype Varchar(128)
,
pvar_rootcausesummary text
,
pvar_whyanalysis text
,
pvar_contributingfactors Varchar(128)
,
pvar_correctiveaction text
,
pvar_preventiveaction text
,
pvar_reviewedby  uuid
,
pvar_reviewercomments text
,
pvar_nextstep Varchar(128)
,
pvar_estimatedhrs int

				  ,pvar_modifieduser  uuid  

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:58:13*/
			  IF "Check_Authorization"(pvar_modifieduser, 'RCA', 'edit') THEN


			  pvar_returnMessage:='';

			  if EXISTS (SELECT * from RCA where upper(RCA.rcano) = upper(pvar_rcano) and RCA.tenantid=pvar_tenantid  and RCA.RCAid <> pvar_RCAid)
																THEN

																  pvar_returnMessage := pvar_returnMessage||'RCA No Already Exists.';

																END IF;

                
			  IF(pvar_returnMessage='')
			  THEN
               
                    INSERT INTO RCA_history
SELECT *,NOW(),pvar_modifieduser::uuid,'Modified' FROM RCA
 WHERE RCAid= pvar_RCAid;

                    
                    UPDATE RCA SET
                    rcano=pvar_rcano
,task=pvar_task
,preparedby=pvar_preparedby
,origintype=pvar_origintype
,phaseintroduced=pvar_phaseintroduced
,phasedetected=pvar_phasedetected
,defectdescription=pvar_defectdescription
,rootcausetype=pvar_rootcausetype
,rootcausesummary=pvar_rootcausesummary
,whyanalysis=pvar_whyanalysis
,contributingfactors=pvar_contributingfactors
,correctiveaction=pvar_correctiveaction
,preventiveaction=pvar_preventiveaction
,reviewedby=pvar_reviewedby
,reviewercomments=pvar_reviewercomments
,nextstep=pvar_nextstep
,estimatedhrs=pvar_estimatedhrs

                    
                    ,modifieduser=pvar_modifieduser,modifieddate=NOW()
                    WHERE RCAid=pvar_RCAid;

                    

                    


					
							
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
																,'Update_RCA'
																,'Authorization Failed Update_RCA'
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
						,'Update_RCA'
						,'update failed'
						);
                        pvar_returnMessage := 'Update_RCA - update failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

