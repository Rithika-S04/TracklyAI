
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_Meeting"
              (
			  pvar_Meetingid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"Meetingid" uuid
,meetingno Varchar
,meetingtitle Varchar
,meetingdescription text
,meetingtype Varchar
,project Varchar
,client Varchar
,milestone Varchar
,scheduledstart Varchar
,scheduledend Varchar
,actualstart Varchar
,actualend Varchar
,durationminutes Varchar
,locationtype Varchar
,physicallocation Varchar
,virtualplatform Varchar
,meetingurl Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:00:31*/
			  		 
              RETURN QUERY
			  SELECT  
				 Meeting.tenantid
,tenant.businessname as _tenantname
,Meeting.Meetingid
,Meeting.meetingno
,Meeting.meetingtitle
,Meeting.meetingdescription
,CAST(_MeetingType.meetingtype AS VARCHAR) as meetingtype
,CAST(__Project.projectname AS VARCHAR) as project
,CAST(___ClientInfo.clientname AS VARCHAR) as client
,CAST(____Milestone.milestonename AS VARCHAR) as milestone
,CAST(COALESCE(to_char(Meeting.scheduledstart,'dd/MM/yyyy HH24:MI'),'') AS Varchar) as scheduledstart
,CAST(COALESCE(to_char(Meeting.scheduledend,'dd/MM/yyyy HH24:MI'),'') AS Varchar) as scheduledend
,CAST(COALESCE(to_char(Meeting.actualstart,'dd/MM/yyyy HH24:MI'),'') AS Varchar) as actualstart
,CAST(COALESCE(to_char(Meeting.actualend,'dd/MM/yyyy HH24:MI'),'') AS Varchar) as actualend
,Meeting.durationminutes
,Meeting.locationtype
,Meeting.physicallocation
,CAST(_____MeetingPlatform.platformname AS VARCHAR) as virtualplatform
,Meeting.meetingurl

				 ,Meeting.createduser,Meeting.createddate,Meeting.modifieduser,Meeting.modifieddate
                 
                 
				 
			  FROM  Meeting 
 LEFT OUTER JOIN tenant ON Meeting.tenantid=tenant.tenantid
LEFT OUTER JOIN MeetingType _MeetingType ON Meeting.meetingtype=_MeetingType.MeetingTypeid
LEFT OUTER JOIN Project __Project ON Meeting.project=__Project.Projectid
LEFT OUTER JOIN ClientInfo ___ClientInfo ON Meeting.client=___ClientInfo.ClientInfoid
LEFT OUTER JOIN Milestone ____Milestone ON Meeting.milestone=____Milestone.Milestoneid
LEFT OUTER JOIN MeetingPlatform _____MeetingPlatform ON Meeting.virtualplatform=_____MeetingPlatform.MeetingPlatformid

			  WHERE CAST(Meeting.Meetingid AS Varchar)=pvar_Meetingid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

