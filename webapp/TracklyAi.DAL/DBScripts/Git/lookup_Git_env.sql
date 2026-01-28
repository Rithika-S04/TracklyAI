
								CREATE OR REPLACE FUNCTION  "lookup_Git_env"
								(
                                
                                
                                )
								RETURNS TABLE("EnvironmentListid" Varchar
,environment Varchar
) 
						 		AS $BODY$
                                
								BEGIN
								/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:58:59*/
							    
                                
                                RETURN QUERY        
								SELECT  
								CAST(EnvironmentList.EnvironmentListid AS Varchar) as EnvironmentListid,CAST(EnvironmentList.environment AS Varchar) as environment
								FROM EnvironmentList
								 WHERE EnvironmentList.isdeleted=false 

 ORDER BY EnvironmentList.environment ASC
                                ;
								
											
								END
                                $BODY$
                                LANGUAGE plpgsql;

