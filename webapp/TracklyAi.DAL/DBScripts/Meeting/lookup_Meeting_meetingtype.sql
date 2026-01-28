
								CREATE OR REPLACE FUNCTION  "lookup_Meeting_meetingtype"
								(
                                
                                
                                )
								RETURNS TABLE("MeetingTypeid" Varchar
,meetingtype Varchar
) 
						 		AS $BODY$
                                
								BEGIN
								/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:00:31*/
							    
                                
                                RETURN QUERY        
								SELECT  
								CAST(MeetingType.MeetingTypeid AS Varchar) as MeetingTypeid,CAST(MeetingType.meetingtype AS Varchar) as meetingtype
								FROM MeetingType
								 WHERE MeetingType.isdeleted=false 

 ORDER BY MeetingType.meetingtype ASC
                                ;
								
											
								END
                                $BODY$
                                LANGUAGE plpgsql;

