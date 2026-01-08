 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_Bug"
			  (
				  pvar_Bugid Varchar
			  )
			  RETURNS TABLE(
                issueno Varchar
,project uuid
,modules uuid
,modulename Varchar
,issuetitle Varchar
,issuedescription text
,issuescreenshort Varchar
,issuetype Varchar
,reportedby uuid
,reporteddate date
,istriagged Boolean
,reviewstatus Varchar
,revieweddate date
,testerstatus Varchar
,testercomment Varchar
,results Varchar
,testingcloseddate date
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,Bugid uuid
                ,applicationdetails JSON
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:46:09*/
               
              RETURN QUERY
			  SELECT 
				 Bug.issueno
,Bug.project
,Bug.modules
,Bug.modulename
,Bug.issuetitle
,Bug.issuedescription
,Bug.issuescreenshort
,Bug.issuetype
,Bug.reportedby
,Bug.reporteddate
,COALESCE(Bug.istriagged,true) as istriagged
,Bug.reviewstatus
,Bug.revieweddate
,Bug.testerstatus
,Bug.testercomment
,Bug.results
,Bug.testingcloseddate

				 ,Bug.createduser,Bug.createddate,Bug.modifieduser,Bug.modifieddate
				 ,Bug.tenantid
                 ,Bug.Bugid
                 ,(SELECT json_agg(J) FROM (
											 SELECT 
											 Bug_applicationdetails.Bugid
                                             ,Bug_applicationdetails.Bug_applicationdetailsid   
											 ,Bug_applicationdetails.url
,Bug_applicationdetails.applicationusername
,Bug_applicationdetails.password
 
											  
											 FROM Bug_applicationdetails
											 WHERE 
											 Bug_applicationdetails.Bugid=Bug.Bugid
                                             AND COALESCE(Bug_applicationdetails.isdeleted,false) = false 
                                             ORDER BY record_order ASC
											) J) as applicationdetails
   
			  FROM Bug
			  WHERE CAST(Bug.Bugid AS Varchar)=pvar_Bugid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

