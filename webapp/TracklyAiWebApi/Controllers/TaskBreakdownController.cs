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
				//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:47:31
				public class TaskBreakdownController : BaseController
				{
				    public TaskBreakdownController(IHttpContextAccessor httpContextAccessor,IOptions<ConnectionSettings> connectionSettings, ILoggerFactory loggerFactory, IConfiguration configuration,IWebHostEnvironment hostingEnvironment)
				    {
					     _configuration = configuration;
					     _logger = loggerFactory.CreateLogger<TaskBreakdownController>();
					     _connectionSettings = connectionSettings;
					     objTaskBreakdownDAL = new TaskBreakdownDAL(_connectionSettings.Value.ConnectionString);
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
				private TaskBreakdownDAL objTaskBreakdownDAL;
                private External_System_DAL obj_External_System_DAL;
				private IOptions<ConnectionSettings> _connectionSettings;
				private ILogger _logger;
				private IConfiguration _configuration;
				private IWebHostEnvironment hostingEnv;
                private ExternalSystemUtility objExternalSystemUtitlity;
                private string pvar_tenantid="|";
                private string pvar_usersid="";

			    [HttpGet()]
			  [ActionName("getById_task")]
			  public virtual System.Data.DataTable getById_task(string TaskBreakdownid)
			  {
					DataTable dtTaskBreakdown_task = new DataTable();
					try
					{
						dtTaskBreakdown_task = objTaskBreakdownDAL.getById_task(TaskBreakdownid);
					}
					catch (Exception ex)
					{
                         _logger.LogError(ex,"An exception occurred in - getById_task, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
    
					}
					return dtTaskBreakdown_task;


			  }

[HttpGet()]
			  [ActionName("getById_breakdownandestimation")]
			  public virtual System.Data.DataTable getById_breakdownandestimation(string TaskBreakdownid)
			  {
					DataTable dtTaskBreakdown_breakdownandestimation = new DataTable();
					try
					{
						dtTaskBreakdown_breakdownandestimation = objTaskBreakdownDAL.getById_breakdownandestimation(TaskBreakdownid);
					}
					catch (Exception ex)
					{
                         _logger.LogError(ex,"An exception occurred in - getById_breakdownandestimation, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
    
					}
					return dtTaskBreakdown_breakdownandestimation;


			  }


            [HttpPost()]
            [ActionName("Add_Task_Breakdown")]
            public virtual IActionResult Add_Task_Breakdown([FromBody]TaskBreakdownModel model)
            { 
              string message = "";
                
                access_logsdetailsModel obj_access_logsdetailsModel = new access_logsdetailsModel();
                   obj_access_logsdetailsModel.action_method_name="Add_Task_Breakdown";
            try{

            if (ModelState.IsValid)
            {

            	TaskBreakdownModelValidator validator = new TaskBreakdownModelValidator();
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

		       
                                 

                                
            		                
                                     message = objTaskBreakdownDAL.Add_Task_Breakdown(model);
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

            	_logger.LogError("TaskBreakdownModel - Add_Task_Breakdown , Validation Error :" + message);
            	message = ("Validation Error : " + message);
            }






            }catch(Exception ex){
               message=ex.Message;
               _logger.LogError(ex,"An exception occurred in - Add_Task_Breakdown, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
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
			  [ActionName("getById_TaskBreakdown")]
			  public virtual TaskBreakdownModel getById_TaskBreakdown(string TaskBreakdownid,string loginUserID="")
			  { 
				    TaskBreakdownModel objTaskBreakdown = new TaskBreakdownModel();
					try
					{
						  objTaskBreakdown = objTaskBreakdownDAL.getById_TaskBreakdown(TaskBreakdownid);
					}
					catch (Exception ex)
					{
                         _logger.LogError(ex,"An exception occurred in - getById_TaskBreakdown, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
            
					}
					return objTaskBreakdown;

			  }
			  [HttpPost()]
			  [ActionName("Update_Task_Breakdown")]
			  public virtual IActionResult Update_Task_Breakdown([FromBody]TaskBreakdownModel model)
			  { 
				    string message = "";
                   access_logsdetailsModel obj_access_logsdetailsModel = new access_logsdetailsModel();
                   obj_access_logsdetailsModel.action_method_name="Update_Task_Breakdown";

					try{

					if (ModelState.IsValid)
					{

						TaskBreakdownModelValidator validator = new TaskBreakdownModelValidator();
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

		       
                                 
		       
                                	
							    message = objTaskBreakdownDAL.Update_Task_Breakdown(model);	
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

						_logger.LogError("TaskBreakdownModel - Update_Task_Breakdown, Validation Error :" + message);
					
						//return BadRequest("Validation Error : " + message);
					}






					}catch(Exception ex){
                        
						message=ex.Message;
					    _logger.LogError(ex,"An exception occurred in - Update_Task_Breakdown, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
           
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
            public virtual async Task<string> Remove_Task_Breakdown(string TaskBreakdownid,string loginUserID="")
			{
					string message ="";
                    access_logsdetailsModel obj_access_logsdetailsModel = new access_logsdetailsModel();
                   obj_access_logsdetailsModel.action_method_name="Remove_Task_Breakdown";

					try{
						
						  var authHeader = HttpContext.Request.Headers["Authorization"][0];
	                        if (authHeader.StartsWith("Bearer "))
	                        {
		                        
		                      
		                      
		                      var token = authHeader.Substring("Bearer ".Length);
		                         
		                        String[] userdetails=obj_External_System_DAL.get_users_by_token(token);
		                        loginUserID=userdetails[0].ToString();
                                obj_access_logsdetailsModel.access_logsid=new Guid(userdetails[1].ToString());
		       
                                 
                        	 message = objTaskBreakdownDAL.Remove_Task_Breakdown(TaskBreakdownid,loginUserID);
						    }
	                        else{
		                        message = "Invalid Token";
		                       
	                        }
					 

					}catch(Exception ex){
						message=ex.Message;
                         _logger.LogError(ex,"An exception occurred in - Remove_Task_Breakdown, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
                         
					}
                    if(obj_access_logsdetailsModel.access_logsid !=null)
                    {
                         obj_access_logsdetailsModel.api_response=message.Replace("\"",""); 
                         obj_External_System_DAL.create_access_logs_details(obj_access_logsdetailsModel);
                    }
                 
					return message;

			}
[HttpGet()]
			
			[ActionName("Added_Task_Breakdown")]
			public virtual JObject Added_Task_Breakdown(string tenantid
,string verifiedstatus=""
,string loginUserID="",int? pagesize=100 , int? pagenumber=0,string searchterm="",string  sort_fields = "")
			{
					 
				  	JObject jsonTaskBreakdown = null;
					try
					{
                        tenantid=pvar_tenantid;
						jsonTaskBreakdown = objTaskBreakdownDAL.Added_Task_Breakdown( tenantid
, verifiedstatus
,pagesize,pagenumber,searchterm,sort_fields);
					}
					catch (Exception ex)
					{
                             _logger.LogError(ex,"An exception occurred in - Added_Task_Breakdown, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
                        
					}
					return jsonTaskBreakdown;

			   }
			   
[HttpGet()]
			
			[ActionName("get_all_TaskBreakdown")]
			public virtual System.Data.DataTable get_all_TaskBreakdown(string tenantid,string searchterm="",string pagesize = "50", string pagenumber = "1",string loginUserID="")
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
				  	DataTable dtTaskBreakdown = new DataTable();
					try
					{
                        tenantid=pvar_tenantid;
						dtTaskBreakdown = objTaskBreakdownDAL.get_all_TaskBreakdown(tenantid,searchterm,pageSize,pageNumber);
					}
					catch (Exception ex)
					{
                          _logger.LogError(ex,"An exception occurred in - get_all_TaskBreakdown, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
					    
					}
					return dtTaskBreakdown;

			   }
[HttpGet()]
			
			[ActionName("count_of_TaskBreakdown")]
			public virtual System.Data.DataTable count_of_TaskBreakdown(string tenantid
)
			{
					 
				  	DataTable dtTaskBreakdown = new DataTable();
					try
					{
                        tenantid=pvar_tenantid;
						dtTaskBreakdown = objTaskBreakdownDAL.count_of_TaskBreakdown( tenantid
);
					}
					catch (Exception ex)
					{
                          _logger.LogError(ex,"An exception occurred in - count_of_TaskBreakdown, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
                         
					}
					return dtTaskBreakdown;

			   }
			   
[HttpGet()]
			
			[ActionName("Task_Breakdown_for_Review")]
			public virtual JObject Task_Breakdown_for_Review(string tenantid
,string verifiedstatus=""
,string loginUserID="",int? pagesize=100 , int? pagenumber=0,string searchterm="",string  sort_fields = "")
			{
					 
				  	JObject jsonTaskBreakdown = null;
					try
					{
                        tenantid=pvar_tenantid;
						jsonTaskBreakdown = objTaskBreakdownDAL.Task_Breakdown_for_Review( tenantid
, verifiedstatus
,pagesize,pagenumber,searchterm,sort_fields);
					}
					catch (Exception ex)
					{
                             _logger.LogError(ex,"An exception occurred in - Task_Breakdown_for_Review, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
                        
					}
					return jsonTaskBreakdown;

			   }
			   
[HttpPost()]
            [ActionName("verify_TaskBreakdown")]       
            public virtual string verify_TaskBreakdown([FromBody] TaskBreakdownReviewModel model)
			{
					string message ="";

					try{
						  model.verifiedby = pvar_usersid;
						  message = objTaskBreakdownDAL.verify_TaskBreakdown(model);
						 
						 

					}catch(Exception ex){
						message=ex.Message;
                         _logger.LogError(ex,"An exception occurred in - verify_TaskBreakdown, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
                          
					}
					
					return message;

			}
[HttpGet()]
			
			[ActionName("Task_Breakdown_List")]
			public virtual JObject Task_Breakdown_List(string tenantid
,string loginUserID="",int? pagesize=100 , int? pagenumber=0,string searchterm="",string  sort_fields = "")
			{
					 
				  	JObject jsonTaskBreakdown = null;
					try
					{
                        tenantid=pvar_tenantid;
						jsonTaskBreakdown = objTaskBreakdownDAL.Task_Breakdown_List( tenantid
,pagesize,pagenumber,searchterm,sort_fields);
					}
					catch (Exception ex)
					{
                             _logger.LogError(ex,"An exception occurred in - Task_Breakdown_List, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
                        
					}
					return jsonTaskBreakdown;

			   }
			   
[HttpGet()]
			  [ActionName("getById_allinfo_TaskBreakdown")]
			  public virtual System.Data.DataTable getById_allinfo_TaskBreakdown(string TaskBreakdownid)
			  { 
				    DataTable dtTaskBreakdown = new DataTable();
					try
					{
						  dtTaskBreakdown = objTaskBreakdownDAL.getById_allinfo_TaskBreakdown(TaskBreakdownid);
					}
					catch (Exception ex)
					{
                         _logger.LogError(ex,"An exception occurred in - getById_allinfo_TaskBreakdown, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
   
					}
					return dtTaskBreakdown;

			  }
[HttpGet()]
							[ActionName("lookup_TaskBreakdown_taskdetails")]
							public virtual System.Data.DataTable lookup_TaskBreakdown_taskdetails(String tenantid,string searchterm="",string pagesize="50", string pagenumber="1",string loginUserID="")
							{
									DataTable dtTaskBreakdown = new DataTable();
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
										dtTaskBreakdown = objTaskBreakdownDAL.lookup_TaskBreakdown_taskdetails(tenantid,searchterm,pageSize, pageNumber);
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_TaskBreakdown_taskdetails, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtTaskBreakdown;
							}
[HttpGet()]
							[ActionName("lookup_TaskBreakdown_owner")]
							public virtual System.Data.DataTable lookup_TaskBreakdown_owner(String tenantid,string loginUserID="")
							{
									DataTable dtTaskBreakdown = new DataTable();
									try
									{   
                                        tenantid=pvar_tenantid;
                                        
										dtTaskBreakdown = objTaskBreakdownDAL.lookup_TaskBreakdown_owner(tenantid);
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_TaskBreakdown_owner, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtTaskBreakdown;
							}

[HttpGet()]
							[ActionName("lookup_change_TaskBreakdown_taskdetails")]
							public virtual System.Data.DataTable lookup_change_TaskBreakdown_taskdetails(string Taskid,string loginUserID="")
							{
									DataTable dtTask = new DataTable();
									try
									{
										dtTask = objTaskBreakdownDAL.lookup_change_TaskBreakdown_taskdetails(Taskid);
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_change_TaskBreakdown_taskdetails, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtTask;
							}





				}


			}
