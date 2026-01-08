
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_Forum"
              (
			  pvar_Forumid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"Forumid" uuid
,name Varchar
,description text
,type Varchar
,orderindex int
,threadcount int
,messagecount int
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
				
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:47:58*/
			  		 
              RETURN QUERY
			  SELECT  
				 Forum.tenantid
,tenant.businessname as _tenantname
,Forum.Forumid
,Forum.name
,Forum.description
,CAST(_ForumType.forumtype AS VARCHAR) as type
,Forum.orderindex
,Forum.threadcount
,Forum.messagecount

				 ,Forum.createduser,Forum.createddate,Forum.modifieduser,Forum.modifieddate
                 
                 
				 
			  FROM  Forum 
 LEFT OUTER JOIN tenant ON Forum.tenantid=tenant.tenantid
LEFT OUTER JOIN ForumType _ForumType ON Forum.type=_ForumType.ForumTypeid

			  WHERE CAST(Forum.Forumid AS Varchar)=pvar_Forumid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

