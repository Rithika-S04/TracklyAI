
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_Story"
              (
			  pvar_Storyid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"Storyid" uuid
,project Varchar
,epic Varchar
,requirement Varchar
,storyno uuid
,storytitle Varchar
,storydescription text
,userstorystatement text
,storystatus Varchar
,storytype Varchar
,priority int
,storypoints int
,estimatedhours int
,duedate Varchar
,startdate Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/09/2026 14:45:02*/
			  		 
              RETURN QUERY
			  SELECT  
				 Story.tenantid
,tenant.businessname as _tenantname
,Story.Storyid
,CAST(_Project.projectname||' '||_Project.projectno AS VARCHAR) as project
,CAST(__Epic.epicname||' '||__Epic.epicno AS VARCHAR) as epic
,CAST(___Requirement.requirementtitle||' '||___Requirement.requirementno AS VARCHAR) as requirement
,Story.storyno
,Story.storytitle
,Story.storydescription
,Story.userstorystatement
,Story.storystatus
,Story.storytype
,Story.priority
,Story.storypoints
,Story.estimatedhours
,CAST(COALESCE(to_char(Story.duedate,'dd/MM/yyyy'),'') AS Varchar) as duedate
,CAST(COALESCE(to_char(Story.startdate,'dd/MM/yyyy'),'') AS Varchar) as startdate

				 ,Story.createduser,Story.createddate,Story.modifieduser,Story.modifieddate
                 
                 
				 
			  FROM  Story 
 LEFT OUTER JOIN tenant ON Story.tenantid=tenant.tenantid
INNER JOIN Project _Project ON Story.project=_Project.Projectid
INNER JOIN Epic __Epic ON Story.epic=__Epic.Epicid
LEFT OUTER JOIN Requirement ___Requirement ON Story.requirement=___Requirement.Requirementid

			  WHERE CAST(Story.Storyid AS Varchar)=pvar_Storyid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

