 
			  
			  CREATE OR REPLACE FUNCTION  "get_all_MeetingType"
              (
			  pvar_tenantid Varchar=null
              )
			  RETURNS TABLE(
                meetingtype Varchar
,meetingtypedescription Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                ,"MeetingTypeid" uuid
               )
               AS $BODY$
               BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:00:14*/

			 
                RETURN QUERY
                SELECT 
                MeetingType.meetingtype
,MeetingType.meetingtypedescription

                ,MeetingType.createduser,MeetingType.createddate,MeetingType.modifieduser,MeetingType.modifieddate
                ,MeetingType.MeetingTypeid
                FROM MeetingType
			    
                 WHERE MeetingType.isdeleted=false
                ;
			 

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

