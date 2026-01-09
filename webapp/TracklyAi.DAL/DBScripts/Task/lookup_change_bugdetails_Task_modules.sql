
								CREATE OR REPLACE FUNCTION "lookup_change_bugdetails_Task_modules"
								(
                                pvar_Modulesid Varchar(50)=null
								)
                                RETURNS TABLE("Modulesid" Varchar
,project Varchar
,modulename Varchar
) 
						 		AS $BODY$
								BEGIN
								/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/09/2026 08:23:07*/
										
                                RETURN QUERY
								SELECT  
									CAST(Modules.Modulesid AS Varchar) as Modulesid
,CAST(Modules.project AS Varchar) as project
,CAST(Modules.modulename AS Varchar) as modulename

								FROM Modules
							    WHERE (CAST(Modules.Modulesid AS VARCHAR) = pvar_Modulesid)
;
								
											
								
								END
                                $BODY$
                                LANGUAGE plpgsql;

