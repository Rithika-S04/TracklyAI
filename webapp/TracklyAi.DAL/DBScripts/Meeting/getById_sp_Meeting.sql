 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_Meeting"
			  (
				  pvar_Meetingid Varchar
			  )
			  RETURNS TABLE(
                meetingno Varchar
,meetingtitle Varchar
,meetingdescription text
,meetingtype uuid
,project uuid
,client uuid
,milestone uuid
,scheduledstart Timestamp(3)
,scheduledend Timestamp(3)
,actualstart Timestamp(3)
,actualend Timestamp(3)
,durationminutes Varchar
,locationtype Varchar
,physicallocation Varchar
,virtualplatform uuid
,meetingurl Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,Meetingid uuid
                
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:00:31*/
               
              RETURN QUERY
			  SELECT 
				 Meeting.meetingno
,Meeting.meetingtitle
,Meeting.meetingdescription
,Meeting.meetingtype
,Meeting.project
,Meeting.client
,Meeting.milestone
,Meeting.scheduledstart
,Meeting.scheduledend
,Meeting.actualstart
,Meeting.actualend
,Meeting.durationminutes
,Meeting.locationtype
,Meeting.physicallocation
,Meeting.virtualplatform
,Meeting.meetingurl

				 ,Meeting.createduser,Meeting.createddate,Meeting.modifieduser,Meeting.modifieddate
				 ,Meeting.tenantid
                 ,Meeting.Meetingid
                    
			  FROM Meeting
			  WHERE CAST(Meeting.Meetingid AS Varchar)=pvar_Meetingid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

