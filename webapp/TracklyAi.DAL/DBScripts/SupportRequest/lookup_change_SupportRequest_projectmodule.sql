
								CREATE OR REPLACE FUNCTION  "lookup_change_SupportRequest_projectmodule"(
								pvar_Modulesid Varchar(50)=null
                                )
								RETURNS TABLE("Modulesid" Varchar
,modulename Varchar
,description Varchar
) 
						 		AS $BODY$
								BEGIN
								/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:58:35*/
										
                                RETURN QUERY
								SELECT  
									CAST(Modules.Modulesid AS Varchar) as Modulesid
,CAST(Modules.modulename AS Varchar) as modulename
,CAST(Modules.description AS Varchar) as description

								FROM Modules
							   WHERE (CAST(Modules.Modulesid AS VARCHAR) = pvar_Modulesid)
;
								
											
								END
                                $BODY$
                                LANGUAGE plpgsql;

