CREATE OR REPLACE FUNCTION "getById_sp_Bug_applicationdetails"(
												 pvar_Bugid Varchar(50)
											 )
                                             RETURNS TABLE("Bugid" uuid,"Bug_applicationdetailsid" uuid ,url Varchar
,applicationusername Varchar
,password Varchar
)
											 AS $BODY$
											 BEGIN
											 
											 RETURN QUERY
											 SELECT 
											 Bug_applicationdetails.Bugid
                                             ,Bug_applicationdetails.Bug_applicationdetailsid   
											 ,Bug_applicationdetails.url
,Bug_applicationdetails.applicationusername
,Bug_applicationdetails.password
 
											 
											 FROM Bug_applicationdetails
											 WHERE 
											 CAST(Bug_applicationdetails.Bugid AS VARCHAR)=pvar_Bugid
                                             AND COALESCE(Bug_applicationdetails.isdeleted,false) = false   
                                             ORDER BY record_order ASC;
											
											 END
                                             $BODY$
                                             LANGUAGE plpgsql;

