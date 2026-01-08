
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_Milestone"
              (
			  pvar_Milestoneid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"Milestoneid" uuid
,project Varchar
,milestoneno Varchar
,milestonename Varchar
,milestonedescription text
,milestonestartdate Varchar
,milestoneduedate Varchar
,assignedto Varchar
,priority Varchar
,milestonestatus Varchar
,milestoneattachment Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:47:35*/
			  		 
              RETURN QUERY
			  SELECT  
				 Milestone.tenantid
,tenant.businessname as _tenantname
,Milestone.Milestoneid
,CAST(_Project.projectname||' '||_Project.projectowner||' '||_Project.projectstatus AS VARCHAR) as project
,Milestone.milestoneno
,Milestone.milestonename
,Milestone.milestonedescription
,CAST(COALESCE(to_char(Milestone.milestonestartdate,'dd/MM/yyyy'),'') AS Varchar) as milestonestartdate
,CAST(COALESCE(to_char(Milestone.milestoneduedate,'dd/MM/yyyy'),'') AS Varchar) as milestoneduedate
,Milestone.assignedto
,Milestone.priority
,Milestone.milestonestatus
,Milestone.milestoneattachment

				 ,Milestone.createduser,Milestone.createddate,Milestone.modifieduser,Milestone.modifieddate
                 
                 
				 
			  FROM  Milestone 
 LEFT OUTER JOIN tenant ON Milestone.tenantid=tenant.tenantid
LEFT OUTER JOIN Project _Project ON Milestone.project=_Project.Projectid

			  WHERE CAST(Milestone.Milestoneid AS Varchar)=pvar_Milestoneid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

