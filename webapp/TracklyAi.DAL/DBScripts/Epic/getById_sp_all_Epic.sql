
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_Epic"
              (
			  pvar_Epicid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"Epicid" uuid
,project Varchar
,requirement Varchar
,linkedrequirement Varchar
,epicno Varchar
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
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:01:04*/
			  		 
              RETURN QUERY
			  SELECT  
				 Epic.tenantid
,tenant.businessname as _tenantname
,Epic.Epicid
,CAST(_Project.projectname||' '||_Project.projectno AS VARCHAR) as project
,CAST(__Requirement.requirementtitle||' '||__Requirement.requirementno AS VARCHAR) as requirement
,Epic.linkedrequirement
,Epic.epicno
,Epic.epicname
,Epic.epicdescription
,Epic.epicpriority
,Epic.epicstatus
,CAST(___users.username||' '||___users.userrole AS VARCHAR) as epicowner
,CAST(COALESCE(to_char(Epic.epicstartdate,'dd/MM/yyyy'),'') AS Varchar) as epicstartdate
,CAST(COALESCE(to_char(Epic.epicduedate,'dd/MM/yyyy'),'') AS Varchar) as epicduedate

				 ,Epic.createduser,Epic.createddate,Epic.modifieduser,Epic.modifieddate
                 
                 
				 
			  FROM  Epic 
 LEFT OUTER JOIN tenant ON Epic.tenantid=tenant.tenantid
LEFT OUTER JOIN Project _Project ON Epic.project=_Project.Projectid
LEFT OUTER JOIN Requirement __Requirement ON Epic.requirement=__Requirement.Requirementid
LEFT OUTER JOIN users ___users ON Epic.epicowner=___users.usersid

			  WHERE CAST(Epic.Epicid AS Varchar)=pvar_Epicid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

