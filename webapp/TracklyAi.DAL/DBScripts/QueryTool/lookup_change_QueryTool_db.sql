
								CREATE OR REPLACE FUNCTION  "lookup_change_QueryTool_db"(
								pvar_DatabaseDetailsid Varchar(50)=null
                                )
								RETURNS TABLE("DatabaseDetailsid" Varchar
,environment Varchar
,databaseip Varchar
,password Varchar
,status Varchar
,databasetype Varchar
,isactive Varchar
,portnumber Varchar
,connectionstring Varchar
) 
						 		AS $BODY$
								BEGIN
								/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:59:04*/
										
                                RETURN QUERY
								SELECT  
									CAST(DatabaseDetails.DatabaseDetailsid AS Varchar) as DatabaseDetailsid
,CAST(DatabaseDetails.environment AS Varchar) as environment
,CAST(DatabaseDetails.databaseip AS Varchar) as databaseip
,CAST(DatabaseDetails.password AS Varchar) as password
,CAST(DatabaseDetails.status AS Varchar) as status
,CAST(DatabaseDetails.databasetype AS Varchar) as databasetype
,CAST(DatabaseDetails.isactive AS Varchar) as isactive
,CAST(DatabaseDetails.portnumber AS Varchar) as portnumber
,CAST(DatabaseDetails.connectionstring AS Varchar) as connectionstring

								FROM DatabaseDetails
							   WHERE (CAST(DatabaseDetails.DatabaseDetailsid AS VARCHAR) = pvar_DatabaseDetailsid)
;
								
											
								END
                                $BODY$
                                LANGUAGE plpgsql;

