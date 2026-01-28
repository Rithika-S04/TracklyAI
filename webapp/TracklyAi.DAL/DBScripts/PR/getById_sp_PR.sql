 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_PR"
			  (
				  pvar_PRid Varchar
			  )
			  RETURNS TABLE(
                sourcebranch Varchar
,targetbranch Varchar
,title Varchar
,description text
,assignee Varchar
,reviewer Varchar
,label Varchar
,mergecanstart Varchar
,scheduleddate Timestamp(3)
,commits text
,changes text
,reviewcomment text
,mergedby Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,PRid uuid
                
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:58:40*/
               
              RETURN QUERY
			  SELECT 
				 PR.sourcebranch
,PR.targetbranch
,PR.title
,PR.description
,PR.assignee
,PR.reviewer
,PR.label
,PR.mergecanstart
,PR.scheduleddate
,PR.commits
,PR.changes
,PR.reviewcomment
,PR.mergedby

				 ,PR.createduser,PR.createddate,PR.modifieduser,PR.modifieddate
				 ,PR.tenantid
                 ,PR.PRid
                    
			  FROM PR
			  WHERE CAST(PR.PRid AS Varchar)=pvar_PRid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

