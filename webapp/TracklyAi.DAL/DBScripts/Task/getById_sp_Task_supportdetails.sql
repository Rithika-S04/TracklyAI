CREATE OR REPLACE FUNCTION "getById_sp_Task_supportdetails"(
												 pvar_Taskid Varchar(50)
											 )
                                             RETURNS TABLE("Taskid" uuid,"Task_supportdetailsid" uuid ,support uuid
,supporttitle Varchar
,project uuid
,supportdescription text
,attachement Varchar
,severity Varchar
,raiseddate date
)
											 AS $BODY$
											 BEGIN
											 
											 RETURN QUERY
											 SELECT 
											 Task_supportdetails.Taskid
                                             ,Task_supportdetails.Task_supportdetailsid   
											 ,Task_supportdetails.support
,Task_supportdetails.supporttitle
,Task_supportdetails.project
,Task_supportdetails.supportdescription
,Task_supportdetails.attachement
,Task_supportdetails.severity
,Task_supportdetails.raiseddate
 
											 
											 FROM Task_supportdetails
											 WHERE 
											 CAST(Task_supportdetails.Taskid AS VARCHAR)=pvar_Taskid
                                             AND COALESCE(Task_supportdetails.isdeleted,false) = false   
                                             ORDER BY record_order DESC;
											
											 END
                                             $BODY$
                                             LANGUAGE plpgsql;

