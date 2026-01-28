 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_EmployeeDashboard"
			  (
				  pvar_EmployeeDashboardid Varchar
			  )
			  RETURNS TABLE(
                employeename Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,EmployeeDashboardid uuid
                
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:01:43*/
               
              RETURN QUERY
			  SELECT 
				 EmployeeDashboard.employeename

				 ,EmployeeDashboard.createduser,EmployeeDashboard.createddate,EmployeeDashboard.modifieduser,EmployeeDashboard.modifieddate
				 ,EmployeeDashboard.tenantid
                 ,EmployeeDashboard.EmployeeDashboardid
                    
			  FROM EmployeeDashboard
			  WHERE CAST(EmployeeDashboard.EmployeeDashboardid AS Varchar)=pvar_EmployeeDashboardid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

