
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_EmployeeDashboard"
              (
			  pvar_EmployeeDashboardid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"EmployeeDashboardid" uuid
,employeename Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/18/2026 16:07:59*/
			  		 
              RETURN QUERY
			  SELECT  
				 EmployeeDashboard.tenantid
,tenant.businessname as _tenantname
,EmployeeDashboard.EmployeeDashboardid
,EmployeeDashboard.employeename

				 ,EmployeeDashboard.createduser,EmployeeDashboard.createddate,EmployeeDashboard.modifieduser,EmployeeDashboard.modifieddate
                 
                 
				 
			  FROM  EmployeeDashboard 
 LEFT OUTER JOIN tenant ON EmployeeDashboard.tenantid=tenant.tenantid

			  WHERE CAST(EmployeeDashboard.EmployeeDashboardid AS Varchar)=pvar_EmployeeDashboardid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

