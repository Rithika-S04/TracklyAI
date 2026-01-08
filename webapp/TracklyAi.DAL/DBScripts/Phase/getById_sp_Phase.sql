 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_Phase"
			  (
				  pvar_Phaseid Varchar
			  )
			  RETURNS TABLE(
                project uuid
,phasename Varchar
,phasedescription text
,phasestartdate date
,phaseenddate date
,phaseowner uuid
,priority Varchar
,status Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,Phaseid uuid
                
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:48:04*/
               
              RETURN QUERY
			  SELECT 
				 Phase.project
,Phase.phasename
,Phase.phasedescription
,Phase.phasestartdate
,Phase.phaseenddate
,Phase.phaseowner
,Phase.priority
,Phase.status

				 ,Phase.createduser,Phase.createddate,Phase.modifieduser,Phase.modifieddate
				 ,Phase.tenantid
                 ,Phase.Phaseid
                    
			  FROM Phase
			  WHERE CAST(Phase.Phaseid AS Varchar)=pvar_Phaseid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

