
			  CREATE OR REPLACE FUNCTION  "Add_RCA"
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
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);lvar_curday_rcano Varchar(10);lvar_val_rcano int;
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:45:32*/
		

			  
                                                                                    if pvar_RCAid is null then
                                                                                    pvar_RCAid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
select cast(to_char(NOW(),'yyyy') as Varchar(4)) || RIGHT('00' ||cast(to_char(NOW(),'MM') as Varchar(2)),2) 
                                        || RIGHT('00' ||cast(to_char(NOW(),'dd') as Varchar(2)),2) INTO lvar_curday_rcano;
                                        select COALESCE(max(RIGHT(RCA.rcano,5)),'0') INTO lvar_val_rcano from
                                        RCA where substring(RCA.rcano,1,8) = lvar_curday_rcano and (RCA.rcano) NOT LIKE '%/%';
                                        lvar_val_rcano:=lvar_val_rcano + 1;
                                        pvar_rcano:= (lvar_curday_rcano||'-'|| cast(to_char(lvar_val_rcano,'fm00000') as Varchar(5)));

			  IF "Check_Authorization"(pvar_createduser, 'RCA', 'create') THEN
			  pvar_returnMessage:='';
			  IF EXISTS (SELECT * from RCA where upper(RCA.rcano::varchar) = upper(pvar_rcano::varchar) and RCA.tenantid=pvar_tenantid)
																THEN

																pvar_returnMessage := pvar_returnMessage||'RCA No Already Exists.';

																END IF;

                
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO RCA(
				 rcano
,task
,preparedby
,origintype
,phaseintroduced
,phasedetected
,defectdescription
,rootcausetype
,rootcausesummary
,whyanalysis
,contributingfactors
,correctiveaction
,preventiveaction
,reviewedby
,reviewercomments
,nextstep
,estimatedhrs

				 ,createduser
				 ,RCAid
				 ,tenantid
                
			  )
			  VALUES (
 				 pvar_rcano
,pvar_task
,pvar_preparedby
,pvar_origintype
,pvar_phaseintroduced
,pvar_phasedetected
,pvar_defectdescription
,pvar_rootcausetype
,pvar_rootcausesummary
,pvar_whyanalysis
,pvar_contributingfactors
,pvar_correctiveaction
,pvar_preventiveaction
,pvar_reviewedby
,pvar_reviewercomments
,pvar_nextstep
,pvar_estimatedhrs

				 ,pvar_createduser
				 ,pvar_RCAid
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
																,'Add_RCA'
																,'Authorization Failed Add_RCA'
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
						,'Add_RCA'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_RCA - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

