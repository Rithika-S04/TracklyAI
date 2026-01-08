
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_RCA"
              (
			  pvar_RCAid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"RCAid" uuid
,rcano Varchar
,task Varchar
,preparedby Varchar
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
,reviewedby Varchar
,reviewercomments text
,nextstep Varchar
,estimatedhrs int
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:45:32*/
			  		 
              RETURN QUERY
			  SELECT  
				 RCA.tenantid
,tenant.businessname as _tenantname
,RCA.RCAid
,RCA.rcano
,CAST(_Task.tasknumber AS VARCHAR) as task
,CAST(__users.username||' '||__users.userrole AS VARCHAR) as preparedby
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
,CAST(___users.username||' '||___users.userrole AS VARCHAR) as reviewedby
,RCA.reviewercomments
,RCA.nextstep
,RCA.estimatedhrs

				 ,RCA.createduser,RCA.createddate,RCA.modifieduser,RCA.modifieddate
                 
                 
				 
			  FROM  RCA 
 LEFT OUTER JOIN tenant ON RCA.tenantid=tenant.tenantid
LEFT OUTER JOIN Task _Task ON RCA.task=_Task.Taskid
LEFT OUTER JOIN users __users ON RCA.preparedby=__users.usersid
LEFT OUTER JOIN users ___users ON RCA.reviewedby=___users.usersid

			  WHERE CAST(RCA.RCAid AS Varchar)=pvar_RCAid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

