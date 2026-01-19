
								CREATE OR REPLACE FUNCTION "lookup_change_supportdetails_Task_support"
								(
                                pvar_SupportRequestid Varchar(50)=null
								)
                                RETURNS TABLE("SupportRequestid" Varchar
,supportno Varchar
,supporttitle Varchar
,project Varchar
,supportdescription Varchar
,attachement Varchar
,severity Varchar
,raiseddate Varchar
) 
						 		AS $BODY$
								BEGIN
								/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/15/2026 11:35:06*/
										
                                RETURN QUERY
								SELECT  
									CAST(SupportRequest.SupportRequestid AS Varchar) as SupportRequestid
,CAST(SupportRequest.supportno AS Varchar) as supportno
,CAST (SupportRequest.supporttitle AS VARCHAR) as supporttitle
,CAST (SupportRequest.project AS VARCHAR) as project
,CAST (SupportRequest.supportdescription AS VARCHAR) as supportdescription
,CAST (SupportRequest.attachement AS VARCHAR) as attachement
,CAST (SupportRequest.severity AS VARCHAR) as severity
,CAST(COALESCE(to_char(raiseddate,'dd/MM/yyyy'),'') AS Varchar) as raiseddate

								FROM SupportRequest
							    WHERE (CAST(SupportRequest.SupportRequestid AS VARCHAR) = pvar_SupportRequestid)
;
								
											
								
								END
                                $BODY$
                                LANGUAGE plpgsql;

