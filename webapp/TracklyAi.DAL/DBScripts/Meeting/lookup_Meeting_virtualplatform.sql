
								CREATE OR REPLACE FUNCTION  "lookup_Meeting_virtualplatform"
								(
                                
                                
                                )
								RETURNS TABLE("MeetingPlatformid" Varchar
,platformname Varchar
) 
						 		AS $BODY$
                                
								BEGIN
								/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:00:31*/
							    
                                
                                RETURN QUERY        
								SELECT  
								CAST(MeetingPlatform.MeetingPlatformid AS Varchar) as MeetingPlatformid,CAST(MeetingPlatform.platformname AS Varchar) as platformname
								FROM MeetingPlatform
								 WHERE MeetingPlatform.isdeleted=false 

 ORDER BY MeetingPlatform.platformname ASC
                                ;
								
											
								END
                                $BODY$
                                LANGUAGE plpgsql;

