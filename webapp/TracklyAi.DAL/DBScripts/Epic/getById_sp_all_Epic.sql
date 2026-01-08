
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_Epic"
              (
			  pvar_Epicid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"Epicid" uuid
,project Varchar
,phase Varchar
,milestone Varchar
,requirement Varchar
,requirementdescription text
,linkedrequirement Varchar
,epicname Varchar
,epicdescription text
,epicpriority Varchar
,epicstatus Varchar
,epicowner Varchar
,epicstartdate Varchar
,epicduedate Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:48:10*/
			  		 
              RETURN QUERY
			  SELECT  
				 Epic.tenantid
,tenant.businessname as _tenantname
,Epic.Epicid
,CAST(_Project.projectname||' '||_Project.projectowner||' '||_Project.projectstatus AS VARCHAR) as project
,CAST(__Phase.phasename||' '||__Phase.status AS VARCHAR) as phase
,CAST(___Milestone.milestonename||' '||___Milestone.milestonestatus AS VARCHAR) as milestone
,CAST(____Requirement.requirementtitle||' '||____Requirement.requirementno AS VARCHAR) as requirement
,Epic.requirementdescription
,Epic.linkedrequirement
,Epic.epicname
,Epic.epicdescription
,Epic.epicpriority
,Epic.epicstatus
,CAST(_____users.username||' '||_____users.userrole AS VARCHAR) as epicowner
,CAST(COALESCE(to_char(Epic.epicstartdate,'dd/MM/yyyy'),'') AS Varchar) as epicstartdate
,CAST(COALESCE(to_char(Epic.epicduedate,'dd/MM/yyyy'),'') AS Varchar) as epicduedate

				 ,Epic.createduser,Epic.createddate,Epic.modifieduser,Epic.modifieddate
                 
                 
				 
			  FROM  Epic 
 LEFT OUTER JOIN tenant ON Epic.tenantid=tenant.tenantid
LEFT OUTER JOIN Project _Project ON Epic.project=_Project.Projectid
LEFT OUTER JOIN Phase __Phase ON Epic.phase=__Phase.Phaseid
LEFT OUTER JOIN Milestone ___Milestone ON Epic.milestone=___Milestone.Milestoneid
LEFT OUTER JOIN Requirement ____Requirement ON Epic.requirement=____Requirement.Requirementid
LEFT OUTER JOIN users _____users ON Epic.epicowner=_____users.usersid

			  WHERE CAST(Epic.Epicid AS Varchar)=pvar_Epicid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

