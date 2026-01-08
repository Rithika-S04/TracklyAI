
			  CREATE OR REPLACE FUNCTION  "Meeting_List"
              (pvar_tenantid Varchar
)
			  RETURNS TABLE(tenantid uuid
,_tenantName Varchar(128)
,Meetingid uuid
,meetingno Varchar,meetingtitle Varchar,meetingdescription text,meetingtype uuid,meetingtype_master Varchar,project uuid,project_master Varchar,client uuid,client_master Varchar,milestone uuid,milestone_master Varchar,scheduledstart Varchar,scheduledend Varchar,actualstart Varchar,actualend Varchar,durationminutes Varchar,locationtype Varchar,physicallocation Varchar,virtualplatform uuid,virtualplatform_master Varchar,meetingurl Varchar,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
)
			  AS $BODY$
              declare lvar_tenantid varchar[];declare lstr_usersid varchar;
              
			  BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:47:41*/
			  		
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
				Meeting.tenantid
,tenant.businessname as _tenantName
,Meeting.Meetingid
,Meeting.meetingno
,Meeting.meetingtitle
,Meeting.meetingdescription
,Meeting.meetingtype
,CAST(_MeetingType.meetingtype AS VARCHAR) as meetingtype_master
,Meeting.project
,CAST(__Project.projectname AS VARCHAR) as project_master
,Meeting.client
,CAST(___ClientInfo.clientname AS VARCHAR) as client_master
,Meeting.milestone
,CAST(____Milestone.milestonename AS VARCHAR) as milestone_master
,CAST(COALESCE(to_char(Meeting.scheduledstart,'dd/MM/yyyy HH24:MI'),'') AS Varchar) as scheduledstart
,CAST(COALESCE(to_char(Meeting.scheduledend,'dd/MM/yyyy HH24:MI'),'') AS Varchar) as scheduledend
,CAST(COALESCE(to_char(Meeting.actualstart,'dd/MM/yyyy HH24:MI'),'') AS Varchar) as actualstart
,CAST(COALESCE(to_char(Meeting.actualend,'dd/MM/yyyy HH24:MI'),'') AS Varchar) as actualend
,Meeting.durationminutes
,Meeting.locationtype
,Meeting.physicallocation
,Meeting.virtualplatform
,CAST(_____MeetingPlatform.platformname AS VARCHAR) as virtualplatform_master
,Meeting.meetingurl

				
				,Meeting.createduser,Meeting.createddate,Meeting.modifieduser,Meeting.modifieddate
				FROM  Meeting 
 LEFT OUTER JOIN tenant ON Meeting.tenantid=tenant.tenantid
LEFT OUTER JOIN MeetingType _MeetingType ON Meeting.meetingtype=_MeetingType.MeetingTypeid
LEFT OUTER JOIN Project __Project ON Meeting.project=__Project.Projectid
LEFT OUTER JOIN ClientInfo ___ClientInfo ON Meeting.client=___ClientInfo.ClientInfoid
LEFT OUTER JOIN Milestone ____Milestone ON Meeting.milestone=____Milestone.Milestoneid
LEFT OUTER JOIN MeetingPlatform _____MeetingPlatform ON Meeting.virtualplatform=_____MeetingPlatform.MeetingPlatformid

				WHERE (lvar_tenantid is null or COALESCE(cast(Meeting.tenantid as varchar), '') = Any(lvar_tenantid)) AND Meeting.isdeleted=false

				 ORDER BY Meeting.createddate DESC;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

