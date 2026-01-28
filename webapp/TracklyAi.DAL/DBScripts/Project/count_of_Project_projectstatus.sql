
			  CREATE OR REPLACE FUNCTION  "count_of_Project_projectstatus"
              (pvar_tenantid Varchar
,pvar_projectname Varchar(1024)
,pvar_startdate_automatonfrom Varchar(1024)
,pvar_startdate_automatonto Varchar(1024)
,pvar_estimatedenddate_automatonfrom Varchar(1024)
,pvar_estimatedenddate_automatonto Varchar(1024)
,pvar_actualenddate_automatonfrom Varchar(1024)
,pvar_actualenddate_automatonto Varchar(1024)
,pvar_deadline_automatonfrom Varchar(1024)
,pvar_deadline_automatonto Varchar(1024)
,pvar_healthstatus Varchar(1024)
,pvar_projectstatus Varchar(1024)
)
			  RETURNS TABLE(count bigint,projectstatus varchar)
			  AS $BODY$
              declare lvar_tenantid varchar[];declare lstr_usersid varchar;
              
			  BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:58:05*/
			  		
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
			  Count(*),Project.projectstatus::varchar as projectstatus
			  FROM Project
			  WHERE (lvar_tenantid is null or COALESCE(cast(Project.tenantid as varchar), '') = Any(lvar_tenantid)) AND Project.isdeleted=false
AND (pvar_projectname is null or LENGTH(CAST(pvar_projectname as Varchar))=0 or CAST(Project.projectname as VARCHAR)=pvar_projectname)
 AND (pvar_startdate_automatonfrom IS NULL OR pvar_startdate_automatonfrom = '' OR Project.startdate >= CAST(pvar_startdate_automatonfrom AS TIMESTAMP(3))) 
                                AND (pvar_startdate_automatonto IS NULL OR pvar_startdate_automatonto = '' OR Project.startdate <= CAST(pvar_startdate_automatonto AS TIMESTAMP(3)))
 AND (pvar_estimatedenddate_automatonfrom IS NULL OR pvar_estimatedenddate_automatonfrom = '' OR Project.estimatedenddate >= CAST(pvar_estimatedenddate_automatonfrom AS TIMESTAMP(3))) 
                                AND (pvar_estimatedenddate_automatonto IS NULL OR pvar_estimatedenddate_automatonto = '' OR Project.estimatedenddate <= CAST(pvar_estimatedenddate_automatonto AS TIMESTAMP(3)))
 AND (pvar_actualenddate_automatonfrom IS NULL OR pvar_actualenddate_automatonfrom = '' OR Project.actualenddate >= CAST(pvar_actualenddate_automatonfrom AS TIMESTAMP(3))) 
                                AND (pvar_actualenddate_automatonto IS NULL OR pvar_actualenddate_automatonto = '' OR Project.actualenddate <= CAST(pvar_actualenddate_automatonto AS TIMESTAMP(3)))
 AND (pvar_deadline_automatonfrom IS NULL OR pvar_deadline_automatonfrom = '' OR Project.deadline >= CAST(pvar_deadline_automatonfrom AS TIMESTAMP(3))) 
                                AND (pvar_deadline_automatonto IS NULL OR pvar_deadline_automatonto = '' OR Project.deadline <= CAST(pvar_deadline_automatonto AS TIMESTAMP(3)))
AND (pvar_healthstatus is null or LENGTH(CAST(pvar_healthstatus as Varchar))=0 or CAST(Project.healthstatus as VARCHAR)=pvar_healthstatus)

               GROUP BY Project.projectstatus;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

