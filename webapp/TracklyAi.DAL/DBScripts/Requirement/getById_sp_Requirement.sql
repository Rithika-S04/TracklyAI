 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_Requirement"
			  (
				  pvar_Requirementid Varchar
			  )
			  RETURNS TABLE(
                project uuid
,requirementno Varchar
,requirementtitle Varchar
,requirementtype Varchar
,requirementdescription text
,detailedspecification text
,linkedrequirement Varchar
,sourcetype Varchar
,sourcedetail Varchar
,submittedby uuid
,submitteddate Timestamp(3)
,prioritylevel Varchar
,businessvalue int
,businessimpact Varchar
,status Varchar
,scopein Varchar
,complexity Varchar
,estimatedefforthour int
,stakeholder Varchar
,primarystakeholder uuid
,businessowner uuid
,technicalowner uuid
,rishlevel Varchar
,riskdescription Varchar
,constraintsin Varchar
,assumptions Varchar
,attachment Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,Requirementid uuid
                ,referenceslink JSON
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/09/2026 07:59:27*/
               
              RETURN QUERY
			  SELECT 
				 Requirement.project
,Requirement.requirementno
,Requirement.requirementtitle
,Requirement.requirementtype
,Requirement.requirementdescription
,Requirement.detailedspecification
,Requirement.linkedrequirement
,Requirement.sourcetype
,Requirement.sourcedetail
,Requirement.submittedby
,Requirement.submitteddate
,Requirement.prioritylevel
,Requirement.businessvalue
,Requirement.businessimpact
,Requirement.status
,Requirement.scopein
,Requirement.complexity
,Requirement.estimatedefforthour
,Requirement.stakeholder
,Requirement.primarystakeholder
,Requirement.businessowner
,Requirement.technicalowner
,Requirement.rishlevel
,Requirement.riskdescription
,Requirement.constraintsin
,Requirement.assumptions
,Requirement.attachment

				 ,Requirement.createduser,Requirement.createddate,Requirement.modifieduser,Requirement.modifieddate
				 ,Requirement.tenantid
                 ,Requirement.Requirementid
                 ,(SELECT json_agg(J) FROM (
											 SELECT 
											 Requirement_referenceslink.Requirementid
                                             ,Requirement_referenceslink.Requirement_referenceslinkid   
											 ,Requirement_referenceslink.referencename
,Requirement_referenceslink.url
 
											  
											 FROM Requirement_referenceslink
											 WHERE 
											 Requirement_referenceslink.Requirementid=Requirement.Requirementid
                                             AND COALESCE(Requirement_referenceslink.isdeleted,false) = false 
                                             ORDER BY record_order DESC
											) J) as referenceslink
   
			  FROM Requirement
			  WHERE CAST(Requirement.Requirementid AS Varchar)=pvar_Requirementid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

