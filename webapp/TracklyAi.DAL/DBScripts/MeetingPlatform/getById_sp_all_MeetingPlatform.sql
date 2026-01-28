
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_MeetingPlatform"
              (
			  pvar_MeetingPlatformid Varchar
			  )
              RETURNS TABLE(
                "MeetingPlatformid" uuid
,platformname Varchar
,platformcode Varchar
,platformdescription text
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:00:39*/
			  		 
              RETURN QUERY
			  SELECT  
				 MeetingPlatform.MeetingPlatformid
,MeetingPlatform.platformname
,MeetingPlatform.platformcode
,MeetingPlatform.platformdescription

				 ,MeetingPlatform.createduser,MeetingPlatform.createddate,MeetingPlatform.modifieduser,MeetingPlatform.modifieddate
                 
                 
				 
			  FROM  MeetingPlatform 

			  WHERE CAST(MeetingPlatform.MeetingPlatformid AS Varchar)=pvar_MeetingPlatformid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

