 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_RCA"
			  (
				  pvar_RCAid Varchar
			  )
			  RETURNS TABLE(
                rcano Varchar
,task uuid
,preparedby uuid
,origintype Varchar
,phaseintroduced Varchar
,phasedetected Varchar
,defectdescription text
,rootcausetype Varchar
,rootcausesummary text
,whyanalysis text
,contributingfactors text
,correctiveaction text
,preventiveaction text
,reviewedby uuid
,reviewercomments text
,nextstep Varchar
,estimatedhrs int
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,RCAid uuid
                
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:58:13*/
               
              RETURN QUERY
			  SELECT 
				 RCA.rcano
,RCA.task
,RCA.preparedby
,RCA.origintype
,RCA.phaseintroduced
,RCA.phasedetected
,RCA.defectdescription
,RCA.rootcausetype
,RCA.rootcausesummary
,RCA.whyanalysis
,RCA.contributingfactors
,RCA.correctiveaction
,RCA.preventiveaction
,RCA.reviewedby
,RCA.reviewercomments
,RCA.nextstep
,RCA.estimatedhrs

				 ,RCA.createduser,RCA.createddate,RCA.modifieduser,RCA.modifieddate
				 ,RCA.tenantid
                 ,RCA.RCAid
                    
			  FROM RCA
			  WHERE CAST(RCA.RCAid AS Varchar)=pvar_RCAid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

