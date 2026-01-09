 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_Sprint"
			  (
				  pvar_Sprintid Varchar
			  )
			  RETURNS TABLE(
                project uuid
,sprintno Varchar
,sprintname Varchar
,sprintstartdate date
,sprintenddate date
,sprintgoal text
,sprintvelocity int
,sprintstatus Varchar
,teammember Varchar
,retrospectivenote text
,sprintreviewdate date
,epic Varchar
,story Varchar
,task Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,Sprintid uuid
                
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/09/2026 08:53:47*/
               
              RETURN QUERY
			  SELECT 
				 Sprint.project
,Sprint.sprintno
,Sprint.sprintname
,Sprint.sprintstartdate
,Sprint.sprintenddate
,Sprint.sprintgoal
,Sprint.sprintvelocity
,Sprint.sprintstatus
,Sprint.teammember
,Sprint.retrospectivenote
,Sprint.sprintreviewdate
,Sprint.epic
,Sprint.story
,Sprint.task

				 ,Sprint.createduser,Sprint.createddate,Sprint.modifieduser,Sprint.modifieddate
				 ,Sprint.tenantid
                 ,Sprint.Sprintid
                    
			  FROM Sprint
			  WHERE CAST(Sprint.Sprintid AS Varchar)=pvar_Sprintid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

