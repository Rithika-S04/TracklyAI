
			  CREATE OR REPLACE FUNCTION  "Update_Client_Info"
			  (
				  pvar_ClientInfoid uuid
,pvar_tenantid uuid
,
pvar_clientid Varchar(256)
,
pvar_clientname Varchar(128)
,
pvar_email Varchar(128)
,
pvar_industry  Varchar(1024)
,
pvar_companysize  Varchar(1024)
,
pvar_billingtier  Varchar(1024)
,
pvar_contractstartdate date
,
pvar_contractenddate date
,
pvar_paymentterm Varchar(256)
,
pvar_status  Varchar(1024)

				  ,pvar_modifieduser  uuid  

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:47:09*/
			  IF "Check_Authorization"(pvar_modifieduser, 'ClientInfo', 'edit') THEN


			  pvar_returnMessage:='';

			  if EXISTS (SELECT * from ClientInfo where upper(ClientInfo.clientid) = upper(pvar_clientid) and ClientInfo.tenantid=pvar_tenantid  and ClientInfo.ClientInfoid <> pvar_ClientInfoid)
																THEN

																  pvar_returnMessage := pvar_returnMessage||'Client ID Already Exists.';

																END IF;
if EXISTS (SELECT * from ClientInfo where upper(ClientInfo.clientname) = upper(pvar_clientname) and ClientInfo.tenantid=pvar_tenantid  and ClientInfo.ClientInfoid <> pvar_ClientInfoid)
																THEN

																  pvar_returnMessage := pvar_returnMessage||'Client Name Already Exists.';

																END IF;

               IF(pvar_billingtier is not null AND pvar_billingtier!='0' AND LENGTH(pvar_billingtier)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_billingtier, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='billingtier'
                                                                and entityname='ClientInfo' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_billingtier, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'billingtier value is invalid';


                                                                END IF;
                                                            END IF;
IF(pvar_companysize is not null AND pvar_companysize!='0' AND LENGTH(pvar_companysize)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_companysize, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='companysize'
                                                                and entityname='ClientInfo' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_companysize, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'companysize value is invalid';


                                                                END IF;
                                                            END IF;
IF(pvar_industry is not null AND pvar_industry!='0' AND LENGTH(pvar_industry)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_industry, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='industry'
                                                                and entityname='ClientInfo' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_industry, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'industry value is invalid';


                                                                END IF;
                                                            END IF;
IF(pvar_status is not null AND pvar_status!='0' AND LENGTH(pvar_status)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_status, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='status'
                                                                and entityname='ClientInfo' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_status, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'status value is invalid';


                                                                END IF;
                                                            END IF;
 
			  IF(pvar_returnMessage='')
			  THEN
               
                    INSERT INTO ClientInfo_history
SELECT *,NOW(),pvar_modifieduser::uuid,'Modified' FROM ClientInfo
 WHERE ClientInfoid= pvar_ClientInfoid;

                    
                    UPDATE ClientInfo SET
                    clientid=pvar_clientid
,clientname=pvar_clientname
,email=pvar_email
,industry=pvar_industry
,companysize=pvar_companysize
,billingtier=pvar_billingtier
,contractstartdate=pvar_contractstartdate
,contractenddate=pvar_contractenddate
,paymentterm=pvar_paymentterm
,status=pvar_status

                    
                    ,modifieduser=pvar_modifieduser,modifieddate=NOW()
                    WHERE ClientInfoid=pvar_ClientInfoid;

                    

                    


					
							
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
																,'Update_Client_Info'
																,'Authorization Failed Update_Client_Info'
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
						,'Update_Client_Info'
						,'update failed'
						);
                        pvar_returnMessage := 'Update_Client_Info - update failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

