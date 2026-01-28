
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_Requirement"
              (
			  pvar_Requirementid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"Requirementid" uuid
,project Varchar
,requirementno Varchar
,requirementtitle Varchar
,requirementtype Varchar
,requirementdescription text
,detailedspecification text
,linkedrequirement Varchar
,sourcetype Varchar
,sourcedetail Varchar
,submittedby Varchar
,submitteddate Varchar
,prioritylevel Varchar
,businessvalue int
,businessimpact Varchar
,status Varchar
,scopein Varchar
,complexity Varchar
,estimatedefforthour int
,stakeholder Varchar
,primarystakeholder Varchar
,businessowner Varchar
,technicalowner Varchar
,rishlevel Varchar
,riskdescription Varchar
,constraintsin Varchar
,assumptions Varchar
,attachment Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                ,"automaton_Requirement_referenceslink" json
                ,"automaton_Requirement_referenceslink_history" json
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:01:18*/
			  		 
              RETURN QUERY
			  SELECT  
				 Requirement.tenantid
,tenant.businessname as _tenantname
,Requirement.Requirementid
,CAST(_Project.projectname||' '||_Project.projectno AS VARCHAR) as project
,Requirement.requirementno
,Requirement.requirementtitle
,Requirement.requirementtype
,Requirement.requirementdescription
,Requirement.detailedspecification
,Requirement.linkedrequirement
,Requirement.sourcetype
,Requirement.sourcedetail
,CAST(__users.username||' '||__users.userrole AS VARCHAR) as submittedby
,CAST(COALESCE(to_char(Requirement.submitteddate,'dd/MM/yyyy HH24:MI'),'') AS Varchar) as submitteddate
,Requirement.prioritylevel
,Requirement.businessvalue
,Requirement.businessimpact
,Requirement.status
,Requirement.scopein
,Requirement.complexity
,Requirement.estimatedefforthour
,Requirement.stakeholder
,CAST(___users.username||' '||___users.userrole AS VARCHAR) as primarystakeholder
,CAST(____users.username||' '||____users.userrole AS VARCHAR) as businessowner
,CAST(_____users.username||' '||_____users.userrole AS VARCHAR) as technicalowner
,Requirement.rishlevel
,Requirement.riskdescription
,Requirement.constraintsin
,Requirement.assumptions
,Requirement.attachment

				 ,Requirement.createduser,Requirement.createddate,Requirement.modifieduser,Requirement.modifieddate
                 ,
						(SELECT json_agg(J) FROM (SELECT   
						Requirement_referenceslink.referencename as "Reference Name"
,Requirement_referenceslink.url as "URL"

							
						FROM  Requirement_referenceslink 

						WHERE Requirement.Requirementid =Requirement_referenceslink.Requirementid
AND COALESCE(Requirement_referenceslink.isdeleted,false) = false 
) J)
						as automaton_Requirement_referenceslink

                 ,
                (
                SELECT json_agg(J) FROM (
                
                SELECT   
                Requirement_referenceslink.referencename as "Reference Name"
,Requirement_referenceslink.url as "URL"

                ,coalesce(Requirement_referenceslink.action,'Added') as action
                 ,users.firstname as actionby
                 ,Requirement_referenceslink.action_date as actiondatewithtime	
                ,CAST(COALESCE(to_char(Requirement_referenceslink.action_date,'dd/MM/yyyy'),'') AS Varchar) as actiondate
                ,CAST(COALESCE(to_char(Requirement_referenceslink.action_date,'HH24:MI'),'') AS Varchar) as actiontime	
                ,users.profilepicture
    
                FROM  Requirement_referenceslink 
INNER JOIN users ON users.usersid=Requirement_referenceslink.action_by

                WHERE Requirement.Requirementid =Requirement_referenceslink.Requirementid

                UNION
                SELECT   
                Requirement_referenceslink_history.referencename as "Reference Name"
,Requirement_referenceslink_history.url as "URL"

                 ,coalesce(Requirement_referenceslink_history.action,'Added') as action
                 ,users.firstname as actionby
                 ,Requirement_referenceslink_history.action_date as actiondatewithtime	
                ,CAST(COALESCE(to_char(Requirement_referenceslink_history.action_date,'dd/MM/yyyy'),'') AS Varchar) as actiondate
                ,CAST(COALESCE(to_char(Requirement_referenceslink_history.action_date,'HH24:MI'),'') AS Varchar) as actiontime	
                ,users.profilepicture
    
                FROM  Requirement_referenceslink_history 
INNER JOIN users ON users.usersid=Requirement_referenceslink_history.action_by

                WHERE Requirement.Requirementid =Requirement_referenceslink_history.Requirementid

                
                ) J)
			    as automaton_Requirement_referenceslink_audit

				 
			  FROM  Requirement 
 LEFT OUTER JOIN tenant ON Requirement.tenantid=tenant.tenantid
INNER JOIN Project _Project ON Requirement.project=_Project.Projectid
INNER JOIN users __users ON Requirement.submittedby=__users.usersid
LEFT OUTER JOIN users ___users ON Requirement.primarystakeholder=___users.usersid
LEFT OUTER JOIN users ____users ON Requirement.businessowner=____users.usersid
LEFT OUTER JOIN users _____users ON Requirement.technicalowner=_____users.usersid

			  WHERE CAST(Requirement.Requirementid AS Varchar)=pvar_Requirementid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

