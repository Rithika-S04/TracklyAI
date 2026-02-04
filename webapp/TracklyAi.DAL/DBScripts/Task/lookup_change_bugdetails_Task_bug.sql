
								CREATE OR REPLACE FUNCTION "lookup_change_bugdetails_Task_bug"
								(
                                pvar_Bugid Varchar(50)=null
								)
                                RETURNS TABLE("Bugid" Varchar
,issueno Varchar
,issuetitle Varchar
,issuedescription Varchar
,issuescreenshort Varchar
,issuetype Varchar
,reportedby Varchar
,istriagged Varchar
,reviewstatus Varchar
) 
						 		AS $BODY$
								BEGIN
								/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 02/03/2026 06:10:38*/
										
                                RETURN QUERY
								SELECT  
									CAST(Bug.Bugid AS Varchar) as Bugid
,CAST(Bug.issueno AS Varchar) as issueno
,CAST (Bug.issuetitle AS VARCHAR) as issuetitle
,CAST (Bug.issuedescription AS VARCHAR) as issuedescription
,CAST (Bug.issuescreenshort AS VARCHAR) as issuescreenshort
,CAST (Bug.issuetype AS VARCHAR) as issuetype
,CAST (Bug.reportedby AS VARCHAR) as reportedby
,CAST (Bug.istriagged AS VARCHAR) as istriagged
,CAST (Bug.reviewstatus AS VARCHAR) as reviewstatus

								FROM Bug
							    WHERE (CAST(Bug.Bugid AS VARCHAR) = pvar_Bugid)
;
								
											
								
								END
                                $BODY$
                                LANGUAGE plpgsql;

