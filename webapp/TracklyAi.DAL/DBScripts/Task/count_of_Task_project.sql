
			  CREATE OR REPLACE FUNCTION  "count_of_Task_project"
              (pvar_tenantid Varchar
,pvar_project Varchar(1024)
,pvar_projectmodule Varchar(1024)
,pvar_startdate_automatonfrom Varchar(1024)
,pvar_startdate_automatonto Varchar(1024)
,pvar_duedate_automatonfrom Varchar(1024)
,pvar_duedate_automatonto Varchar(1024)
,pvar_priority Varchar(1024)
,pvar_taskstatus Varchar(1024)
)
			  RETURNS TABLE(count bigint,project varchar)
			  AS $BODY$
              declare lvar_tenantid varchar[];declare lstr_usersid varchar;
              
			  BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:45:39*/
			  		
                SELECT  SPLIT_PART(pvar_tenantid, '|', 1),SPLIT_PART(pvar_tenantid, '|', 2) into lstr_usersid,pvar_tenantid;
		        
                if(pvar_tenantid is null or pvar_tenantid='' or pvar_tenantid='00000000-0000-0000-0000-000000000000')	
				then
                    SELECT STRING_TO_ARRAY(viewertenantids, ',') into lvar_tenantid
				    FROM users where users.usersid::varchar=lstr_usersid;	
                    if(lvar_tenantid is NULL)
					then 
						SELECT array_agg(tenant.tenantid) INTO lvar_tenantid FROM tenant;
               
					end if;
                else 
				  lvar_tenantid=ARRAY[pvar_tenantid];
                end if;
                lvar_tenantid := lvar_tenantid || ARRAY[''::character varying] || ARRAY['00000000-0000-0000-0000-000000000000'::character varying];



              
              RETURN QUERY
			  SELECT  
			  Count(*),Task.project::varchar as project
			  FROM Task
			  WHERE (lvar_tenantid is null or COALESCE(cast(Task.tenantid as varchar), '') = Any(lvar_tenantid)) AND Task.isdeleted=false
AND (pvar_projectmodule is null or LENGTH(CAST(pvar_projectmodule as Varchar))=0 or CAST(Task.projectmodule as VARCHAR)=pvar_projectmodule)
 AND (pvar_startdate_automatonfrom IS NULL OR pvar_startdate_automatonfrom = '' OR Task.startdate >= CAST(pvar_startdate_automatonfrom AS TIMESTAMP(3))) 
                                AND (pvar_startdate_automatonto IS NULL OR pvar_startdate_automatonto = '' OR Task.startdate <= CAST(pvar_startdate_automatonto AS TIMESTAMP(3)))
 AND (pvar_duedate_automatonfrom IS NULL OR pvar_duedate_automatonfrom = '' OR Task.duedate >= CAST(pvar_duedate_automatonfrom AS TIMESTAMP(3))) 
                                AND (pvar_duedate_automatonto IS NULL OR pvar_duedate_automatonto = '' OR Task.duedate <= CAST(pvar_duedate_automatonto AS TIMESTAMP(3)))
AND (pvar_priority is null or LENGTH(CAST(pvar_priority as Varchar))=0 or CAST(Task.priority as VARCHAR)=pvar_priority)
AND (pvar_taskstatus is null or LENGTH(CAST(pvar_taskstatus as Varchar))=0 or CAST(Task.taskstatus as VARCHAR)=pvar_taskstatus)

               GROUP BY Task.project;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

