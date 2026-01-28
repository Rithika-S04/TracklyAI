
								CREATE OR REPLACE FUNCTION  "lookup_Forum_type"
								(
                                
                                
                                )
								RETURNS TABLE("ForumTypeid" Varchar
,forumtype Varchar
) 
						 		AS $BODY$
                                
								BEGIN
								/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:00:50*/
							    
                                
                                RETURN QUERY        
								SELECT  
								CAST(ForumType.ForumTypeid AS Varchar) as ForumTypeid,CAST(ForumType.forumtype AS Varchar) as forumtype
								FROM ForumType
								 WHERE ForumType.isdeleted=false 

 ORDER BY ForumType.forumtype ASC
                                ;
								
											
								END
                                $BODY$
                                LANGUAGE plpgsql;

