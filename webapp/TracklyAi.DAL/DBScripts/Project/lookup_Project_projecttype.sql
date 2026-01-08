
								CREATE OR REPLACE FUNCTION  "lookup_Project_projecttype"
								(
                                
                                
                                )
								RETURNS TABLE("ProjectTypeid" Varchar
,projecttype Varchar
) 
						 		AS $BODY$
                                
								BEGIN
								/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:45:19*/
							    
                                
                                RETURN QUERY        
								SELECT  
								CAST(ProjectType.ProjectTypeid AS Varchar) as ProjectTypeid,CAST(ProjectType.projecttype AS Varchar) as projecttype
								FROM ProjectType
								 WHERE ProjectType.isdeleted=false 

 ORDER BY ProjectType.projecttype ASC
                                ;
								
											
								END
                                $BODY$
                                LANGUAGE plpgsql;

