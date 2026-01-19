 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_Project"
			  (
				  pvar_Projectid Varchar
			  )
			  RETURNS TABLE(
                projectno Varchar
,projectname Varchar
,projectdescription text
,projectowner uuid
,teamname Varchar
,teammembername uuid
,teammemberstatus Varchar
,projecttype uuid
,projectcategory uuid
,startdate date
,estimatedenddate date
,actualenddate date
,deadline date
,healthstatus Varchar
,projectstatus Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,Projectid uuid
                
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/15/2026 23:23:11*/
               
              RETURN QUERY
			  SELECT 
				 Project.projectno
,Project.projectname
,Project.projectdescription
,Project.projectowner
,Project.teamname
,Project.teammembername
,Project.teammemberstatus
,Project.projecttype
,Project.projectcategory
,Project.startdate
,Project.estimatedenddate
,Project.actualenddate
,Project.deadline
,Project.healthstatus
,Project.projectstatus

				 ,Project.createduser,Project.createddate,Project.modifieduser,Project.modifieddate
				 ,Project.tenantid
                 ,Project.Projectid
                    
			  FROM Project
			  WHERE CAST(Project.Projectid AS Varchar)=pvar_Projectid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

