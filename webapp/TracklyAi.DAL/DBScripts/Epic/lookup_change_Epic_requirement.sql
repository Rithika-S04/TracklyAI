
								CREATE OR REPLACE FUNCTION  "lookup_change_Epic_requirement"(
								pvar_Requirementid Varchar(50)=null
                                )
								RETURNS TABLE("Requirementid" Varchar
,requirementtitle Varchar
,requirementno Varchar
,requirementdescription Varchar
) 
						 		AS $BODY$
								BEGIN
								/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:48:09*/
										
                                RETURN QUERY
								SELECT  
									CAST(Requirement.Requirementid AS Varchar) as Requirementid
,CAST(Requirement.requirementtitle AS Varchar) as requirementtitle
,CAST(Requirement.requirementno AS Varchar) as requirementno
,CAST(Requirement.requirementdescription AS Varchar) as requirementdescription

								FROM Requirement
							   WHERE (CAST(Requirement.Requirementid AS VARCHAR) = pvar_Requirementid)
;
								
											
								END
                                $BODY$
                                LANGUAGE plpgsql;

