CREATE OR REPLACE FUNCTION "getById_sp_Requirement_referenceslink"(
												 pvar_Requirementid Varchar(50)
											 )
                                             RETURNS TABLE("Requirementid" uuid,"Requirement_referenceslinkid" uuid ,referencename Varchar
,url Varchar
)
											 AS $BODY$
											 BEGIN
											 
											 RETURN QUERY
											 SELECT 
											 Requirement_referenceslink.Requirementid
                                             ,Requirement_referenceslink.Requirement_referenceslinkid   
											 ,Requirement_referenceslink.referencename
,Requirement_referenceslink.url
 
											 
											 FROM Requirement_referenceslink
											 WHERE 
											 CAST(Requirement_referenceslink.Requirementid AS VARCHAR)=pvar_Requirementid
                                             AND COALESCE(Requirement_referenceslink.isdeleted,false) = false   
                                             ORDER BY record_order DESC;
											
											 END
                                             $BODY$
                                             LANGUAGE plpgsql;

