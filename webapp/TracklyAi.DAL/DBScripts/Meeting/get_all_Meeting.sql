 
			  
			  CREATE OR REPLACE FUNCTION  "get_all_Meeting"
              (
			  pvar_tenantid Varchar=null
              )
			 RETURNS TABLE(
                meetingno Varchar
,meetingtitle Varchar
,meetingdescription text
,meetingtype uuid
,project uuid
,client uuid
,milestone uuid
,scheduledstart Timestamp(3)
,scheduledend Timestamp(3)
,actualstart Timestamp(3)
,actualend Timestamp(3)
,durationminutes Varchar
,locationtype Varchar
,physicallocation Varchar
,virtualplatform uuid
,meetingurl Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,"Meetingid" uuid
                 
               )
               AS $BODY$
                declare lvar_tenantid varchar[];
                declare lstr_usersid varchar;
               BEGIN
              /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:00:31*/
              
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

				 Meeting.meetingno
,Meeting.meetingtitle
,Meeting.meetingdescription
,Meeting.meetingtype
,Meeting.project
,Meeting.client
,Meeting.milestone
,Meeting.scheduledstart
,Meeting.scheduledend
,Meeting.actualstart
,Meeting.actualend
,Meeting.durationminutes
,Meeting.locationtype
,Meeting.physicallocation
,Meeting.virtualplatform
,Meeting.meetingurl

				 ,Meeting.createduser,Meeting.createddate,Meeting.modifieduser,Meeting.modifieddate
				,Meeting.tenantid 
                ,Meeting.Meetingid
				 
			  FROM Meeting
			  WHERE
               (lvar_tenantid is null or COALESCE(cast(Meeting.tenantid as varchar),'') = Any(lvar_tenantid))
                 
			   AND Meeting.isdeleted=false
			  ;
			 

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

