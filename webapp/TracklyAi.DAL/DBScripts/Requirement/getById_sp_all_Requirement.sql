
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_Requirement"
              (
			  pvar_Requirementid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"Requirementid" uuid
,project Varchar
,parent Varchar
,requirementtype Varchar
,requirementno Varchar
,requirementtitle Varchar
,requirementdescription text
,detailedspecification text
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
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:48:23*/
			  		 
              RETURN QUERY
			  SELECT  
				 Requirement.tenantid
,tenant.businessname as _tenantname
,Requirement.Requirementid
,CAST(_Project.projectname||' '||_Project.projectdescription||' '||_Project.projectowner||' '||_Project.projectstatus AS VARCHAR) as project
,Requirement.parent
,CAST(__RequirementType.requirementtype AS VARCHAR) as requirementtype
,Requirement.requirementno
,Requirement.requirementtitle
,Requirement.requirementdescription
,Requirement.detailedspecification
,CAST(___RequirementSourceType.sourcetype AS VARCHAR) as sourcetype
,Requirement.sourcedetail
,CAST(____users.username||' '||____users.userrole AS VARCHAR) as submittedby
,CAST(COALESCE(to_char(Requirement.submitteddate,'dd/MM/yyyy HH24:MI'),'') AS Varchar) as submitteddate
,Requirement.prioritylevel
,Requirement.businessvalue
,Requirement.businessimpact
,Requirement.status
,Requirement.scopein
,Requirement.complexity
,Requirement.estimatedefforthour
,Requirement.stakeholder
,CAST(_____users.username||' '||_____users.userrole AS VARCHAR) as primarystakeholder
,CAST(______users.username||' '||______users.userrole AS VARCHAR) as businessowner
,CAST(_______users.username||' '||_______users.userrole AS VARCHAR) as technicalowner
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
LEFT OUTER JOIN RequirementType __RequirementType ON Requirement.requirementtype=__RequirementType.RequirementTypeid
LEFT OUTER JOIN RequirementSourceType ___RequirementSourceType ON Requirement.sourcetype=___RequirementSourceType.RequirementSourceTypeid
INNER JOIN users ____users ON Requirement.submittedby=____users.usersid
LEFT OUTER JOIN users _____users ON Requirement.primarystakeholder=_____users.usersid
LEFT OUTER JOIN users ______users ON Requirement.businessowner=______users.usersid
LEFT OUTER JOIN users _______users ON Requirement.technicalowner=_______users.usersid

			  WHERE CAST(Requirement.Requirementid AS Varchar)=pvar_Requirementid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

