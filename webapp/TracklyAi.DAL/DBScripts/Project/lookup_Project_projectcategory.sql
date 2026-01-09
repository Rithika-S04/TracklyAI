
								CREATE OR REPLACE FUNCTION  "lookup_Project_projectcategory"
								(
                                
                                
                                )
								RETURNS TABLE("ProjectCategoryid" Varchar
,projectcategory Varchar
) 
						 		AS $BODY$
                                
								BEGIN
								/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/09/2026 07:34:06*/
							    
                                
                                RETURN QUERY        
								SELECT  
								CAST(ProjectCategory.ProjectCategoryid AS Varchar) as ProjectCategoryid,CAST(ProjectCategory.projectcategory AS Varchar) as projectcategory
								FROM ProjectCategory
								 WHERE ProjectCategory.isdeleted=false 

 ORDER BY ProjectCategory.projectcategory ASC
                                ;
								
											
								END
                                $BODY$
                                LANGUAGE plpgsql;

