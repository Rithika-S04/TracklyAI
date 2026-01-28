
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_Bug"
              (
			  pvar_Bugid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"Bugid" uuid
,issueno Varchar
,project Varchar
,issuetitle Varchar
,issuedescription text
,issuescreenshort Varchar
,issuetype Varchar
,reportedby Varchar
,reporteddate Varchar
,istriagged Boolean
,reviewstatus Varchar
,revieweddate Varchar
,testerstatus Varchar
,testercomment Varchar
,results Varchar
,testingcloseddate Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                ,"automaton_Bug_applicationdetails" json
                ,"automaton_Bug_applicationdetails_history" json
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:58:52*/
			  		 
              RETURN QUERY
			  SELECT  
				 Bug.tenantid
,tenant.businessname as _tenantname
,Bug.Bugid
,Bug.issueno
,CAST(_Project.projectname AS VARCHAR) as project
,Bug.issuetitle
,Bug.issuedescription
,Bug.issuescreenshort
,Bug.issuetype
,CAST(__users.username||' '||__users.userrole AS VARCHAR) as reportedby
,CAST(COALESCE(to_char(Bug.reporteddate,'dd/MM/yyyy'),'') AS Varchar) as reporteddate
,Bug.istriagged
,Bug.reviewstatus
,CAST(COALESCE(to_char(Bug.revieweddate,'dd/MM/yyyy'),'') AS Varchar) as revieweddate
,Bug.testerstatus
,Bug.testercomment
,Bug.results
,CAST(COALESCE(to_char(Bug.testingcloseddate,'dd/MM/yyyy'),'') AS Varchar) as testingcloseddate

				 ,Bug.createduser,Bug.createddate,Bug.modifieduser,Bug.modifieddate
                 ,
						(SELECT json_agg(J) FROM (SELECT   
						Bug_applicationdetails.url as "Url"
,Bug_applicationdetails.applicationusername as "Application Username"
,Bug_applicationdetails.password as "Password"

							
						FROM  Bug_applicationdetails 

						WHERE Bug.Bugid =Bug_applicationdetails.Bugid
AND COALESCE(Bug_applicationdetails.isdeleted,false) = false 
) J)
						as automaton_Bug_applicationdetails

                 ,
                (
                SELECT json_agg(J) FROM (
                
                SELECT   
                Bug_applicationdetails.url as "Url"
,Bug_applicationdetails.applicationusername as "Application Username"
,Bug_applicationdetails.password as "Password"

                ,coalesce(Bug_applicationdetails.action,'Added') as action
                 ,users.firstname as actionby
                 ,Bug_applicationdetails.action_date as actiondatewithtime	
                ,CAST(COALESCE(to_char(Bug_applicationdetails.action_date,'dd/MM/yyyy'),'') AS Varchar) as actiondate
                ,CAST(COALESCE(to_char(Bug_applicationdetails.action_date,'HH24:MI'),'') AS Varchar) as actiontime	
                ,users.profilepicture
    
                FROM  Bug_applicationdetails 
INNER JOIN users ON users.usersid=Bug_applicationdetails.action_by

                WHERE Bug.Bugid =Bug_applicationdetails.Bugid

                UNION
                SELECT   
                Bug_applicationdetails_history.url as "Url"
,Bug_applicationdetails_history.applicationusername as "Application Username"
,Bug_applicationdetails_history.password as "Password"

                 ,coalesce(Bug_applicationdetails_history.action,'Added') as action
                 ,users.firstname as actionby
                 ,Bug_applicationdetails_history.action_date as actiondatewithtime	
                ,CAST(COALESCE(to_char(Bug_applicationdetails_history.action_date,'dd/MM/yyyy'),'') AS Varchar) as actiondate
                ,CAST(COALESCE(to_char(Bug_applicationdetails_history.action_date,'HH24:MI'),'') AS Varchar) as actiontime	
                ,users.profilepicture
    
                FROM  Bug_applicationdetails_history 
INNER JOIN users ON users.usersid=Bug_applicationdetails_history.action_by

                WHERE Bug.Bugid =Bug_applicationdetails_history.Bugid

                
                ) J)
			    as automaton_Bug_applicationdetails_audit

				 
			  FROM  Bug 
 LEFT OUTER JOIN tenant ON Bug.tenantid=tenant.tenantid
LEFT OUTER JOIN Project _Project ON Bug.project=_Project.Projectid
LEFT OUTER JOIN users __users ON Bug.reportedby=__users.usersid

			  WHERE CAST(Bug.Bugid AS Varchar)=pvar_Bugid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

