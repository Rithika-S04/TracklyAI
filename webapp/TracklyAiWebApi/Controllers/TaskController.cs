namespace TracklyAiWebApi.Controllers
			{
				using System;
				using System.Data;
				using System.Linq;
                using Newtonsoft.Json.Linq;
				using Microsoft.AspNetCore.Mvc;
				using System.Collections.Generic;
				using Microsoft.Extensions.Options;
				using Microsoft.Extensions.Logging;
				using Microsoft.AspNetCore.Authorization;
				using Microsoft.Extensions.Configuration;
				using System.IdentityModel.Tokens.Jwt;
				using System.Security.Claims;
				using System.Text;
				using Microsoft.IdentityModel.Tokens;
				using TracklyAi.Models;
				using TracklyAi.DAL;
				using FluentValidation.Results;

				using Microsoft.AspNetCore.Hosting;
				using System.IO;
				using System.Net.Http.Headers;
                using Microsoft.AspNetCore.Http;
                using Newtonsoft.Json;
                using System.Threading.Tasks;
				[Route("api/[controller]/[action]")]
				//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:45:40
				public class TaskController : BaseController
				{
				    public TaskController(IHttpContextAccessor httpContextAccessor,IOptions<ConnectionSettings> connectionSettings, ILoggerFactory loggerFactory, IConfiguration configuration,IWebHostEnvironment hostingEnvironment)
				    {
					     _configuration = configuration;
					     _logger = loggerFactory.CreateLogger<TaskController>();
					     _connectionSettings = connectionSettings;
					     objTaskDAL = new TaskDAL(_connectionSettings.Value.ConnectionString);
                         obj_External_System_DAL =new External_System_DAL(_connectionSettings.Value.ConnectionString);
                         objExternalSystemUtitlity = new ExternalSystemUtility(_connectionSettings, _configuration);
					     hostingEnv = hostingEnvironment;

                            var authHeader = httpContextAccessor.HttpContext.Request.Headers["Authorization"].ToString();

                            if (authHeader.StartsWith("Bearer "))
                            {
                                   var token = authHeader.Substring("Bearer ".Length);
                                   string usersid = obj_External_System_DAL.get_users_info_by_token(token);
                                   string tenantid = string.IsNullOrEmpty(httpContextAccessor.HttpContext.Request.Query["tenantid"]) ? Guid.Empty.ToString(): httpContextAccessor.HttpContext.Request.Query["tenantid"].ToString();
                                   pvar_tenantid = usersid + "|" + tenantid;//usersid+tenantid
                                   pvar_usersid=usersid;

                            }
				    }
				private TaskDAL objTaskDAL;
                private External_System_DAL obj_External_System_DAL;
				private IOptions<ConnectionSettings> _connectionSettings;
				private ILogger _logger;
				private IConfiguration _configuration;
				private IWebHostEnvironment hostingEnv;
                private ExternalSystemUtility objExternalSystemUtitlity;
                private string pvar_tenantid="|";
                private string pvar_usersid="";

			    [HttpGet()]
			  [ActionName("getById_bugdetails")]
			  public virtual System.Data.DataTable getById_bugdetails(string Taskid)
			  {
					DataTable dtTask_bugdetails = new DataTable();
					try
					{
						dtTask_bugdetails = objTaskDAL.getById_bugdetails(Taskid);
					}
					catch (Exception ex)
					{
                         _logger.LogError(ex,"An exception occurred in - getById_bugdetails, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
    
					}
					return dtTask_bugdetails;


			  }

[HttpGet()]
			  [ActionName("getById_supportdetails")]
			  public virtual System.Data.DataTable getById_supportdetails(string Taskid)
			  {
					DataTable dtTask_supportdetails = new DataTable();
					try
					{
						dtTask_supportdetails = objTaskDAL.getById_supportdetails(Taskid);
					}
					catch (Exception ex)
					{
                         _logger.LogError(ex,"An exception occurred in - getById_supportdetails, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
    
					}
					return dtTask_supportdetails;


			  }

[HttpGet()]
			  [ActionName("getById_checklist")]
			  public virtual System.Data.DataTable getById_checklist(string Taskid)
			  {
					DataTable dtTask_checklist = new DataTable();
					try
					{
						dtTask_checklist = objTaskDAL.getById_checklist(Taskid);
					}
					catch (Exception ex)
					{
                         _logger.LogError(ex,"An exception occurred in - getById_checklist, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
    
					}
					return dtTask_checklist;


			  }


            [HttpPost()]
            [ActionName("Add_Task")]
            public virtual IActionResult Add_Task([FromBody]TaskModel model)
            { 
              string message = "";
                
                access_logsdetailsModel obj_access_logsdetailsModel = new access_logsdetailsModel();
                   obj_access_logsdetailsModel.action_method_name="Add_Task";
            try{

            if (ModelState.IsValid)
            {

            	TaskModelValidator validator = new TaskModelValidator();
            	ValidationResult results = validator.Validate(model);
            	if (!results.IsValid)
            	{
            		var errorCollection = string.Join(" | ", results.Errors.Select(e => e.ErrorMessage.Replace("{propertyName}",e.PropertyName)));
             		message = ("Validation Error : " + errorCollection);


            	}else{

                                   var authHeader = HttpContext.Request.Headers["Authorization"][0];
                                if (authHeader.StartsWith("Bearer "))
                                {
                                     
		                      
                                var token = authHeader.Substring("Bearer ".Length);
		                        String[] userdetails=obj_External_System_DAL.get_users_by_token(token);
                                model.createduser=new Guid(userdetails[0].ToString());
                                obj_access_logsdetailsModel.access_logsid=new Guid(userdetails[1].ToString());

		       
                                 

                                
            		                
                                     message = objTaskDAL.Add_Task(model);
                               }
                                else{
                                  message = "Invalid Token";
                                 }

            	}


            }
            else
            {
            	var errorCollection = string.Join(" | ", ModelState.Values.SelectMany(v => v.Errors).Select(e => e.ErrorMessage));
            	message = errorCollection.ToString();

            	_logger.LogError("TaskModel - Add_Task , Validation Error :" + message);
            	message = ("Validation Error : " + message);
            }






            }catch(Exception ex){
               message=ex.Message;
               _logger.LogError(ex,"An exception occurred in - Add_Task, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
            }
            if(obj_access_logsdetailsModel.access_logsid !=null)
            {
                 obj_access_logsdetailsModel.api_response=message.Replace("\"",""); 
                 obj_External_System_DAL.create_access_logs_details(obj_access_logsdetailsModel);
            }

            if(message.Replace("\"","").Contains("201.1"))
                    return Ok(message);
                    else if(message.Replace("\"","")=="401.1")
                    return Unauthorized(message);
                    else
                    return BadRequest(message);


             }
[HttpGet()]
			  [ActionName("getById_Task")]
			  public virtual TaskModel getById_Task(string Taskid,string loginUserID="")
			  { 
				    TaskModel objTask = new TaskModel();
					try
					{
						  objTask = objTaskDAL.getById_Task(Taskid);
					}
					catch (Exception ex)
					{
                         _logger.LogError(ex,"An exception occurred in - getById_Task, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
            
					}
					return objTask;

			  }
			  [HttpPost()]
			  [ActionName("Update_Task")]
			  public virtual IActionResult Update_Task([FromBody]TaskModel model)
			  { 
				    string message = "";
                   access_logsdetailsModel obj_access_logsdetailsModel = new access_logsdetailsModel();
                   obj_access_logsdetailsModel.action_method_name="Update_Task";

					try{

					if (ModelState.IsValid)
					{

						TaskModelValidator validator = new TaskModelValidator();
						ValidationResult results = validator.Validate(model);
						if (!results.IsValid)
						{
							var errorCollection = string.Join(" | ", results.Errors.Select(e => e.ErrorMessage.Replace("{propertyName}",e.PropertyName)));
							message = errorCollection.ToString();
							//return BadRequest("Validation Error : " + message);

						}else{
                            var authHeader = HttpContext.Request.Headers["Authorization"][0];
	                        if (authHeader.StartsWith("Bearer "))
	                        {
		                       
                                 
		                      
                                var token = authHeader.Substring("Bearer ".Length);
		                        String[] userdetails=obj_External_System_DAL.get_users_by_token(token);
                                model.modifieduser=new Guid(userdetails[0].ToString());
                                obj_access_logsdetailsModel.access_logsid=new Guid(userdetails[1].ToString());

		       
                                 
		       
                                	
							    message = objTaskDAL.Update_Task(model);	
                            }
                            else{
                                message = "Invalid Token";
                                 
                            }
							
						}


					}
					else
					{
						var errorCollection = string.Join(" | ", ModelState.Values.SelectMany(v => v.Errors).Select(e => e.ErrorMessage));
						message = errorCollection.ToString();

						_logger.LogError("TaskModel - Update_Task, Validation Error :" + message);
					
						//return BadRequest("Validation Error : " + message);
					}






					}catch(Exception ex){
                        
						message=ex.Message;
					    _logger.LogError(ex,"An exception occurred in - Update_Task, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
           
					}

                    if(obj_access_logsdetailsModel.access_logsid !=null)
                    {
                            obj_access_logsdetailsModel.api_response=message.Replace("\"",""); 
                            obj_External_System_DAL.create_access_logs_details(obj_access_logsdetailsModel);
                    }

					if(message.Replace("\"","")=="201.1")
					return Ok(message);
					else if(message.Replace("\"","")=="401.1")
					return Unauthorized(message);
					else
					return BadRequest(message);

					


			   }
[HttpGet()]
            public virtual async Task<string> Remove_Task(string Taskid,string loginUserID="")
			{
					string message ="";
                    access_logsdetailsModel obj_access_logsdetailsModel = new access_logsdetailsModel();
                   obj_access_logsdetailsModel.action_method_name="Remove_Task";

					try{
						
						  var authHeader = HttpContext.Request.Headers["Authorization"][0];
	                        if (authHeader.StartsWith("Bearer "))
	                        {
		                        
		                      
		                      
		                      var token = authHeader.Substring("Bearer ".Length);
		                         
		                        String[] userdetails=obj_External_System_DAL.get_users_by_token(token);
		                        loginUserID=userdetails[0].ToString();
                                obj_access_logsdetailsModel.access_logsid=new Guid(userdetails[1].ToString());
		       
                                 
                        	 message = objTaskDAL.Remove_Task(Taskid,loginUserID);
						    }
	                        else{
		                        message = "Invalid Token";
		                       
	                        }
					 

					}catch(Exception ex){
						message=ex.Message;
                         _logger.LogError(ex,"An exception occurred in - Remove_Task, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
                         
					}
                    if(obj_access_logsdetailsModel.access_logsid !=null)
                    {
                         obj_access_logsdetailsModel.api_response=message.Replace("\"",""); 
                         obj_External_System_DAL.create_access_logs_details(obj_access_logsdetailsModel);
                    }
                 
					return message;

			}
[HttpGet()]
			
			[ActionName("Custom_Task_List")]
			public virtual JObject Custom_Task_List(string tenantid
,string startdate_automatonfrom=""
,string startdate_automatonto=""
,string duedate_automatonfrom=""
,string duedate_automatonto=""
,string priority=""
,string taskstatus=""
,string loginUserID="",int? pagesize=100 , int? pagenumber=0,string searchterm="",string  sort_fields = "")
			{
					 
				  	JObject jsonTask = null;
					try
					{
                        tenantid=pvar_tenantid;
						jsonTask = objTaskDAL.Custom_Task_List( tenantid
, startdate_automatonfrom
, startdate_automatonto
, duedate_automatonfrom
, duedate_automatonto
, priority
, taskstatus
,pagesize,pagenumber,searchterm,sort_fields);
					}
					catch (Exception ex)
					{
                             _logger.LogError(ex,"An exception occurred in - Custom_Task_List, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
                        
					}
					return jsonTask;

			   }
			   
[HttpGet()]
			
			[ActionName("get_all_Task")]
			public virtual System.Data.DataTable get_all_Task(string tenantid,string searchterm="",string pagesize = "50", string pagenumber = "1",string loginUserID="")
			{
					  int? pageSize = null; 
                     if (!string.IsNullOrEmpty(pagesize))
                     {                 
                     pageSize = int.Parse(pagesize);
                     }
                     int? pageNumber = null;
                     if (!string.IsNullOrEmpty(pagenumber))
                     {
 
                     pageNumber = int.Parse(pagenumber);
                     pageNumber--;//0 based index for page numbers
                     }
				  	DataTable dtTask = new DataTable();
					try
					{
                        tenantid=pvar_tenantid;
						dtTask = objTaskDAL.get_all_Task(tenantid,searchterm,pageSize,pageNumber);
					}
					catch (Exception ex)
					{
                          _logger.LogError(ex,"An exception occurred in - get_all_Task, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
					    
					}
					return dtTask;

			   }
[HttpGet()]
			
			[ActionName("count_of_Task_taskstatus")]
			public virtual System.Data.DataTable count_of_Task_taskstatus(string tenantid
,string startdate_automatonfrom=""
,string startdate_automatonto=""
,string duedate_automatonfrom=""
,string duedate_automatonto=""
,string priority=""
,string taskstatus=""
)
			{
					 
				  	DataTable dtTask = new DataTable();
					try
					{
                        tenantid=pvar_tenantid;
						dtTask = objTaskDAL.count_of_Task_taskstatus( tenantid
, startdate_automatonfrom
, startdate_automatonto
, duedate_automatonfrom
, duedate_automatonto
, priority
, taskstatus
);
					}
					catch (Exception ex)
					{
                          _logger.LogError(ex,"An exception occurred in - count_of_Task_taskstatus, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
                         
					}
					return dtTask;

			   }
			   
[HttpGet()]
			
			[ActionName("Task_List")]
			public virtual JObject Task_List(string tenantid
,string project=""
,string projectmodule=""
,string startdate_automatonfrom=""
,string startdate_automatonto=""
,string duedate_automatonfrom=""
,string duedate_automatonto=""
,string priority=""
,string taskstatus=""
,string loginUserID="",int? pagesize=100 , int? pagenumber=0,string searchterm="",string  sort_fields = "")
			{
					 
				  	JObject jsonTask = null;
					try
					{
                        tenantid=pvar_tenantid;
						jsonTask = objTaskDAL.Task_List( tenantid
, project
, projectmodule
, startdate_automatonfrom
, startdate_automatonto
, duedate_automatonfrom
, duedate_automatonto
, priority
, taskstatus
,pagesize,pagenumber,searchterm,sort_fields);
					}
					catch (Exception ex)
					{
                             _logger.LogError(ex,"An exception occurred in - Task_List, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
                        
					}
					return jsonTask;

			   }
			   
[HttpGet()]
			
			[ActionName("count_of_Task_project")]
			public virtual System.Data.DataTable count_of_Task_project(string tenantid
,string project=""
,string projectmodule=""
,string startdate_automatonfrom=""
,string startdate_automatonto=""
,string duedate_automatonfrom=""
,string duedate_automatonto=""
,string priority=""
,string taskstatus=""
)
			{
					 
				  	DataTable dtTask = new DataTable();
					try
					{
                        tenantid=pvar_tenantid;
						dtTask = objTaskDAL.count_of_Task_project( tenantid
, project
, projectmodule
, startdate_automatonfrom
, startdate_automatonto
, duedate_automatonfrom
, duedate_automatonto
, priority
, taskstatus
);
					}
					catch (Exception ex)
					{
                          _logger.LogError(ex,"An exception occurred in - count_of_Task_project, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
                         
					}
					return dtTask;

			   }
			   
[HttpGet()]
			  [ActionName("getById_allinfo_Task")]
			  public virtual System.Data.DataTable getById_allinfo_Task(string Taskid)
			  { 
				    DataTable dtTask = new DataTable();
					try
					{
						  dtTask = objTaskDAL.getById_allinfo_Task(Taskid);
					}
					catch (Exception ex)
					{
                         _logger.LogError(ex,"An exception occurred in - getById_allinfo_Task, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
   
					}
					return dtTask;

			  }
[HttpGet()]
							[ActionName("lookup_Task_project")]
							public virtual System.Data.DataTable lookup_Task_project(String tenantid,string searchterm="",string pagesize="50", string pagenumber="1",string loginUserID="")
							{
									DataTable dtTask = new DataTable();
									try
									{   
                                        tenantid=pvar_tenantid;
                                        int? pageSize = null;
            if (!string.IsNullOrEmpty(pagesize))
            {
                pageSize = int.Parse(pagesize);
            }

            int? pageNumber = null;
            if (!string.IsNullOrEmpty(pagenumber))
            {
                pageNumber = int.Parse(pagenumber);
                pageNumber--;//0 based index for page numbers
            }
										dtTask = objTaskDAL.lookup_Task_project(tenantid,searchterm,pageSize, pageNumber);
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_Task_project, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtTask;
							}
[HttpGet()]
							[ActionName("lookup_Task_projectmodule")]
							public virtual System.Data.DataTable lookup_Task_projectmodule(String tenantid,String project,string searchterm="",string pagesize="50", string pagenumber="1",string loginUserID="")
							{
									DataTable dtTask = new DataTable();
									try
									{   
                                        tenantid=pvar_tenantid;
                                        int? pageSize = null;
            if (!string.IsNullOrEmpty(pagesize))
            {
                pageSize = int.Parse(pagesize);
            }

            int? pageNumber = null;
            if (!string.IsNullOrEmpty(pagenumber))
            {
                pageNumber = int.Parse(pagenumber);
                pageNumber--;//0 based index for page numbers
            }
										dtTask = objTaskDAL.lookup_Task_projectmodule(tenantid,project,searchterm,pageSize, pageNumber);
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_Task_projectmodule, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtTask;
							}
[HttpGet()]
							[ActionName("lookup_Task_tasktype")]
							public virtual System.Data.DataTable lookup_Task_tasktype(string loginUserID="")
							{
									DataTable dtTask = new DataTable();
									try
									{   
                                        
                                        
										dtTask = objTaskDAL.lookup_Task_tasktype();
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_Task_tasktype, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtTask;
							}
[HttpGet()]
							[ActionName("lookup_Task_owner")]
							public virtual System.Data.DataTable lookup_Task_owner(String tenantid,string loginUserID="")
							{
									DataTable dtTask = new DataTable();
									try
									{   
                                        tenantid=pvar_tenantid;
                                        
										dtTask = objTaskDAL.lookup_Task_owner(tenantid);
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_Task_owner, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtTask;
							}
[HttpGet()]
							[ActionName("lookup_Task_notifyuser")]
							public virtual System.Data.DataTable lookup_Task_notifyuser(String tenantid,string loginUserID="")
							{
									DataTable dtTask = new DataTable();
									try
									{   
                                        tenantid=pvar_tenantid;
                                        
										dtTask = objTaskDAL.lookup_Task_notifyuser(tenantid);
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_Task_notifyuser, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtTask;
							}
[HttpGet()]
							[ActionName("lookup_Task_bugdetails_bug")]
							public virtual System.Data.DataTable lookup_Task_bugdetails_bug(String tenantid,string searchterm="",string pagesize="50", string pagenumber="1",string loginUserID="")
							{
									DataTable dtTask = new DataTable();
									try
									{   
                                        tenantid=pvar_tenantid;
                                        int? pageSize = null;
            if (!string.IsNullOrEmpty(pagesize))
            {
                pageSize = int.Parse(pagesize);
            }

            int? pageNumber = null;
            if (!string.IsNullOrEmpty(pagenumber))
            {
                pageNumber = int.Parse(pagenumber);
                pageNumber--;//0 based index for page numbers
            }
										dtTask = objTaskDAL.lookup_Task_bugdetails_bug(tenantid,searchterm,pageSize, pageNumber);
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_Task_bugdetails_bug, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtTask;
							}
[HttpGet()]
							[ActionName("lookup_Task_bugdetails_modules")]
							public virtual System.Data.DataTable lookup_Task_bugdetails_modules(String tenantid,string searchterm="",string pagesize="50", string pagenumber="1",string loginUserID="")
							{
									DataTable dtTask = new DataTable();
									try
									{   
                                        tenantid=pvar_tenantid;
                                        int? pageSize = null;
            if (!string.IsNullOrEmpty(pagesize))
            {
                pageSize = int.Parse(pagesize);
            }

            int? pageNumber = null;
            if (!string.IsNullOrEmpty(pagenumber))
            {
                pageNumber = int.Parse(pagenumber);
                pageNumber--;//0 based index for page numbers
            }
										dtTask = objTaskDAL.lookup_Task_bugdetails_modules(tenantid,searchterm,pageSize, pageNumber);
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_Task_bugdetails_modules, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtTask;
							}
[HttpGet()]
							[ActionName("lookup_Task_bugdetails_reportedby")]
							public virtual System.Data.DataTable lookup_Task_bugdetails_reportedby(String tenantid,string loginUserID="")
							{
									DataTable dtTask = new DataTable();
									try
									{   
                                        tenantid=pvar_tenantid;
                                        
										dtTask = objTaskDAL.lookup_Task_bugdetails_reportedby(tenantid);
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_Task_bugdetails_reportedby, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtTask;
							}
[HttpGet()]
							[ActionName("lookup_Task_supportdetails_support")]
							public virtual System.Data.DataTable lookup_Task_supportdetails_support(String tenantid,string searchterm="",string pagesize="50", string pagenumber="1",string loginUserID="")
							{
									DataTable dtTask = new DataTable();
									try
									{   
                                        tenantid=pvar_tenantid;
                                        int? pageSize = null;
            if (!string.IsNullOrEmpty(pagesize))
            {
                pageSize = int.Parse(pagesize);
            }

            int? pageNumber = null;
            if (!string.IsNullOrEmpty(pagenumber))
            {
                pageNumber = int.Parse(pagenumber);
                pageNumber--;//0 based index for page numbers
            }
										dtTask = objTaskDAL.lookup_Task_supportdetails_support(tenantid,searchterm,pageSize, pageNumber);
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_Task_supportdetails_support, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtTask;
							}
[HttpGet()]
							[ActionName("lookup_Task_supportdetails_project")]
							public virtual System.Data.DataTable lookup_Task_supportdetails_project(String tenantid,string searchterm="",string pagesize="50", string pagenumber="1",string loginUserID="")
							{
									DataTable dtTask = new DataTable();
									try
									{   
                                        tenantid=pvar_tenantid;
                                        int? pageSize = null;
            if (!string.IsNullOrEmpty(pagesize))
            {
                pageSize = int.Parse(pagesize);
            }

            int? pageNumber = null;
            if (!string.IsNullOrEmpty(pagenumber))
            {
                pageNumber = int.Parse(pagenumber);
                pageNumber--;//0 based index for page numbers
            }
										dtTask = objTaskDAL.lookup_Task_supportdetails_project(tenantid,searchterm,pageSize, pageNumber);
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_Task_supportdetails_project, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtTask;
							}
[HttpGet()]
							[ActionName("lookup_Task_checklist_assignedto")]
							public virtual System.Data.DataTable lookup_Task_checklist_assignedto(String tenantid,string loginUserID="")
							{
									DataTable dtTask = new DataTable();
									try
									{   
                                        tenantid=pvar_tenantid;
                                        
										dtTask = objTaskDAL.lookup_Task_checklist_assignedto(tenantid);
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_Task_checklist_assignedto, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtTask;
							}

[HttpGet()]
							[ActionName("lookup_change_Task_projectmodule")]
							public virtual System.Data.DataTable lookup_change_Task_projectmodule(string Modulesid,string loginUserID="")
							{
									DataTable dtModules = new DataTable();
									try
									{
										dtModules = objTaskDAL.lookup_change_Task_projectmodule(Modulesid);
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_change_Task_projectmodule, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtModules;
							}
[HttpGet()]
							[ActionName("lookup_change_Task_project")]
							public virtual System.Data.DataTable lookup_change_Task_project(string Projectid,string loginUserID="")
							{
									DataTable dtProject = new DataTable();
									try
									{
										dtProject = objTaskDAL.lookup_change_Task_project(Projectid);
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_change_Task_project, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtProject;
							}

[HttpGet()]
							[ActionName("lookup_change_supportdetails_Task_project")]
							public virtual System.Data.DataTable lookup_change_supportdetails_Task_project(string Projectid,string loginUserID="")
							{
									DataTable dtProject = new DataTable();
									try
									{
										dtProject = objTaskDAL.lookup_change_supportdetails_Task_project(Projectid);
									}
									catch (Exception ex)
									{
									  _logger.LogError(ex,"An exception occurred in - lookup_change_supportdetails_Task_project, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtProject;
							}
[HttpGet()]
							[ActionName("lookup_change_supportdetails_Task_support")]
							public virtual System.Data.DataTable lookup_change_supportdetails_Task_support(string SupportRequestid,string loginUserID="")
							{
									DataTable dtSupportRequest = new DataTable();
									try
									{
										dtSupportRequest = objTaskDAL.lookup_change_supportdetails_Task_support(SupportRequestid);
									}
									catch (Exception ex)
									{
									  _logger.LogError(ex,"An exception occurred in - lookup_change_supportdetails_Task_support, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtSupportRequest;
							}
[HttpGet()]
							[ActionName("lookup_change_bugdetails_Task_modules")]
							public virtual System.Data.DataTable lookup_change_bugdetails_Task_modules(string Modulesid,string loginUserID="")
							{
									DataTable dtModules = new DataTable();
									try
									{
										dtModules = objTaskDAL.lookup_change_bugdetails_Task_modules(Modulesid);
									}
									catch (Exception ex)
									{
									  _logger.LogError(ex,"An exception occurred in - lookup_change_bugdetails_Task_modules, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtModules;
							}
[HttpGet()]
							[ActionName("lookup_change_bugdetails_Task_bug")]
							public virtual System.Data.DataTable lookup_change_bugdetails_Task_bug(string Bugid,string loginUserID="")
							{
									DataTable dtBug = new DataTable();
									try
									{
										dtBug = objTaskDAL.lookup_change_bugdetails_Task_bug(Bugid);
									}
									catch (Exception ex)
									{
									  _logger.LogError(ex,"An exception occurred in - lookup_change_bugdetails_Task_bug, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtBug;
							}




				}


			}
