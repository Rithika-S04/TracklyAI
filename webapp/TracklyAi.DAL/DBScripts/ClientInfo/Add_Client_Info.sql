
			  CREATE OR REPLACE FUNCTION  "Add_Client_Info"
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
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);lvar_curday_clientid Varchar(10);lvar_val_clientid int;
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:59:56*/
		

			  
                                                                                    if pvar_ClientInfoid is null then
                                                                                    pvar_ClientInfoid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
select cast(to_char(NOW(),'yyyy') as Varchar(4)) || RIGHT('00' ||cast(to_char(NOW(),'MM') as Varchar(2)),2) 
                                        || RIGHT('00' ||cast(to_char(NOW(),'dd') as Varchar(2)),2) INTO lvar_curday_clientid;
                                        select COALESCE(max(RIGHT(ClientInfo.clientid,5)),'0') INTO lvar_val_clientid from
                                        ClientInfo where substring(ClientInfo.clientid,1,8) = lvar_curday_clientid and (ClientInfo.clientid) NOT LIKE '%/%';
                                        lvar_val_clientid:=lvar_val_clientid + 1;
                                        pvar_clientid:= (lvar_curday_clientid||'-'|| cast(to_char(lvar_val_clientid,'fm00000') as Varchar(5)));

			  IF "Check_Authorization"(pvar_createduser, 'ClientInfo', 'create') THEN
			  pvar_returnMessage:='';
			  IF EXISTS (SELECT * from ClientInfo where upper(ClientInfo.clientid::varchar) = upper(pvar_clientid::varchar) and ClientInfo.tenantid=pvar_tenantid)
																THEN

																pvar_returnMessage := pvar_returnMessage||'Client ID Already Exists.';

																END IF;
IF EXISTS (SELECT * from ClientInfo where upper(ClientInfo.clientname::varchar) = upper(pvar_clientname::varchar) and ClientInfo.tenantid=pvar_tenantid)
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
  
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO ClientInfo(
				 clientid
,clientname
,email
,industry
,companysize
,billingtier
,contractstartdate
,contractenddate
,paymentterm
,status

				 ,createduser
				 ,ClientInfoid
				 ,tenantid
                
			  )
			  VALUES (
 				 pvar_clientid
,pvar_clientname
,pvar_email
,pvar_industry
,pvar_companysize
,pvar_billingtier
,pvar_contractstartdate
,pvar_contractenddate
,pvar_paymentterm
,pvar_status

				 ,pvar_createduser
				 ,pvar_ClientInfoid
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
																,'Add_Client_Info'
																,'Authorization Failed Add_Client_Info'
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
						,'Add_Client_Info'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_Client_Info - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

