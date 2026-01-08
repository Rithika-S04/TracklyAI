
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_MeetingType"
              (
			  pvar_MeetingTypeid Varchar
			  )
              RETURNS TABLE(
                "MeetingTypeid" uuid
,meetingtype Varchar
,meetingtypedescription Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:47:25*/
			  		 
              RETURN QUERY
			  SELECT  
				 MeetingType.MeetingTypeid
,MeetingType.meetingtype
,MeetingType.meetingtypedescription

				 ,MeetingType.createduser,MeetingType.createddate,MeetingType.modifieduser,MeetingType.modifieddate
                 
                 
				 
			  FROM  MeetingType 

			  WHERE CAST(MeetingType.MeetingTypeid AS Varchar)=pvar_MeetingTypeid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

