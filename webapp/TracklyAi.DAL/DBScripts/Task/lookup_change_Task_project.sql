
								CREATE OR REPLACE FUNCTION  "lookup_change_Task_project"(
								pvar_Projectid Varchar(50)=null
                                )
								RETURNS TABLE("Projectid" Varchar
,projectname Varchar
,projectdescription Varchar
) 
						 		AS $BODY$
								BEGIN
								/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:45:39*/
										
                                RETURN QUERY
								SELECT  
									CAST(Project.Projectid AS Varchar) as Projectid
,CAST(Project.projectname AS Varchar) as projectname
,CAST(Project.projectdescription AS Varchar) as projectdescription

								FROM Project
							   WHERE (CAST(Project.Projectid AS VARCHAR) = pvar_Projectid)
;
								
											
								END
                                $BODY$
                                LANGUAGE plpgsql;

