
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_PR"
              (
			  pvar_PRid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"PRid" uuid
,sourcebranch Varchar
,targetbranch Varchar
,title Varchar
,description text
,assignee Varchar
,reviewer Varchar
,label Varchar
,mergecanstart Varchar
,scheduleddate Varchar
,commits text
,changes text
,reviewcomment text
,mergedby Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:58:40*/
			  		 
              RETURN QUERY
			  SELECT  
				 PR.tenantid
,tenant.businessname as _tenantname
,PR.PRid
,PR.sourcebranch
,PR.targetbranch
,PR.title
,PR.description
,PR.assignee
,PR.reviewer
,PR.label
,PR.mergecanstart
,CAST(COALESCE(to_char(PR.scheduleddate,'dd/MM/yyyy HH24:MI'),'') AS Varchar) as scheduleddate
,PR.commits
,PR.changes
,PR.reviewcomment
,PR.mergedby

				 ,PR.createduser,PR.createddate,PR.modifieduser,PR.modifieddate
                 
                 
				 
			  FROM  PR 
 LEFT OUTER JOIN tenant ON PR.tenantid=tenant.tenantid

			  WHERE CAST(PR.PRid AS Varchar)=pvar_PRid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

