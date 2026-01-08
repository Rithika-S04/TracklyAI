CREATE OR REPLACE FUNCTION "getById_sp_Task_bugdetails"(
												 pvar_Taskid Varchar(50)
											 )
                                             RETURNS TABLE("Taskid" uuid,"Task_bugdetailsid" uuid ,bug uuid
,issuetitle Varchar
,modules uuid
,issuedescription text
,issuescreenshort Varchar
,issuetype Varchar
,reportedby uuid
,istriagged Boolean
,reviewstatus Varchar
)
											 AS $BODY$
											 BEGIN
											 
											 RETURN QUERY
											 SELECT 
											 Task_bugdetails.Taskid
                                             ,Task_bugdetails.Task_bugdetailsid   
											 ,Task_bugdetails.bug
,Task_bugdetails.issuetitle
,Task_bugdetails.modules
,Task_bugdetails.issuedescription
,Task_bugdetails.issuescreenshort
,Task_bugdetails.issuetype
,Task_bugdetails.reportedby
,Task_bugdetails.istriagged
,Task_bugdetails.reviewstatus
 
											 
											 FROM Task_bugdetails
											 WHERE 
											 CAST(Task_bugdetails.Taskid AS VARCHAR)=pvar_Taskid
                                             AND COALESCE(Task_bugdetails.isdeleted,false) = false   
                                             ORDER BY record_order DESC;
											
											 END
                                             $BODY$
                                             LANGUAGE plpgsql;

