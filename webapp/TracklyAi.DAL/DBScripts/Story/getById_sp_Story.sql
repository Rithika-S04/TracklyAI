 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_Story"
			  (
				  pvar_Storyid Varchar
			  )
			  RETURNS TABLE(
                project uuid
,epic uuid
,requirement uuid
,storyno uuid
,storytitle Varchar
,storydescription text
,userstorystatement text
,storystatus Varchar
,storytype Varchar
,priority int
,storypoints int
,estimatedhours int
,duedate date
,startdate date
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,Storyid uuid
                
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:01:29*/
               
              RETURN QUERY
			  SELECT 
				 Story.project
,Story.epic
,Story.requirement
,Story.storyno
,Story.storytitle
,Story.storydescription
,Story.userstorystatement
,Story.storystatus
,Story.storytype
,Story.priority
,Story.storypoints
,Story.estimatedhours
,Story.duedate
,Story.startdate

				 ,Story.createduser,Story.createddate,Story.modifieduser,Story.modifieddate
				 ,Story.tenantid
                 ,Story.Storyid
                    
			  FROM Story
			  WHERE CAST(Story.Storyid AS Varchar)=pvar_Storyid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

