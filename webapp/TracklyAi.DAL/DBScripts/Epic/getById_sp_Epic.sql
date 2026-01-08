 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_Epic"
			  (
				  pvar_Epicid Varchar
			  )
			  RETURNS TABLE(
                project uuid
,phase uuid
,milestone uuid
,requirement uuid
,requirementdescription text
,linkedrequirement Varchar
,epicname Varchar
,epicdescription text
,epicpriority Varchar
,epicstatus Varchar
,epicowner uuid
,epicstartdate date
,epicduedate date
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,Epicid uuid
                
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:48:10*/
               
              RETURN QUERY
			  SELECT 
				 Epic.project
,Epic.phase
,Epic.milestone
,Epic.requirement
,Epic.requirementdescription
,Epic.linkedrequirement
,Epic.epicname
,Epic.epicdescription
,Epic.epicpriority
,Epic.epicstatus
,Epic.epicowner
,Epic.epicstartdate
,Epic.epicduedate

				 ,Epic.createduser,Epic.createddate,Epic.modifieduser,Epic.modifieddate
				 ,Epic.tenantid
                 ,Epic.Epicid
                    
			  FROM Epic
			  WHERE CAST(Epic.Epicid AS Varchar)=pvar_Epicid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

