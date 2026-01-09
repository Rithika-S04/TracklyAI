 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_Milestone"
			  (
				  pvar_Milestoneid Varchar
			  )
			  RETURNS TABLE(
                project uuid
,milestoneno Varchar
,milestonename Varchar
,milestonedescription text
,milestonestartdate date
,milestoneduedate date
,assignedto Varchar
,priority Varchar
,milestonestatus Varchar
,milestoneattachment Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,Milestoneid uuid
                
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/09/2026 08:24:58*/
               
              RETURN QUERY
			  SELECT 
				 Milestone.project
,Milestone.milestoneno
,Milestone.milestonename
,Milestone.milestonedescription
,Milestone.milestonestartdate
,Milestone.milestoneduedate
,Milestone.assignedto
,Milestone.priority
,Milestone.milestonestatus
,Milestone.milestoneattachment

				 ,Milestone.createduser,Milestone.createddate,Milestone.modifieduser,Milestone.modifieddate
				 ,Milestone.tenantid
                 ,Milestone.Milestoneid
                    
			  FROM Milestone
			  WHERE CAST(Milestone.Milestoneid AS Varchar)=pvar_Milestoneid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

