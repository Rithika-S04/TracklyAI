
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_Phase"
              (
			  pvar_Phaseid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"Phaseid" uuid
,project Varchar
,phasename Varchar
,phasedescription text
,phasestartdate Varchar
,phaseenddate Varchar
,phaseowner Varchar
,priority Varchar
,status Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:48:04*/
			  		 
              RETURN QUERY
			  SELECT  
				 Phase.tenantid
,tenant.businessname as _tenantname
,Phase.Phaseid
,CAST(_Project.projectname||' '||_Project.projectowner||' '||_Project.projectstatus AS VARCHAR) as project
,Phase.phasename
,Phase.phasedescription
,CAST(COALESCE(to_char(Phase.phasestartdate,'dd/MM/yyyy'),'') AS Varchar) as phasestartdate
,CAST(COALESCE(to_char(Phase.phaseenddate,'dd/MM/yyyy'),'') AS Varchar) as phaseenddate
,CAST(__users.username||' '||__users.userrole AS VARCHAR) as phaseowner
,Phase.priority
,Phase.status

				 ,Phase.createduser,Phase.createddate,Phase.modifieduser,Phase.modifieddate
                 
                 
				 
			  FROM  Phase 
 LEFT OUTER JOIN tenant ON Phase.tenantid=tenant.tenantid
LEFT OUTER JOIN Project _Project ON Phase.project=_Project.Projectid
LEFT OUTER JOIN users __users ON Phase.phaseowner=__users.usersid

			  WHERE CAST(Phase.Phaseid AS Varchar)=pvar_Phaseid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

