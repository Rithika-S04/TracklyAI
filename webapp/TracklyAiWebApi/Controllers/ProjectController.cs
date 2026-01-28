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
				//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:58:06
				public class ProjectController : BaseController
				{
				    public ProjectController(IHttpContextAccessor httpContextAccessor,IOptions<ConnectionSettings> connectionSettings, ILoggerFactory loggerFactory, IConfiguration configuration,IWebHostEnvironment hostingEnvironment)
				    {
					     _configuration = configuration;
					     _logger = loggerFactory.CreateLogger<ProjectController>();
					     _connectionSettings = connectionSettings;
					     objProjectDAL = new ProjectDAL(_connectionSettings.Value.ConnectionString);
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
				private ProjectDAL objProjectDAL;
                private External_System_DAL obj_External_System_DAL;
				private IOptions<ConnectionSettings> _connectionSettings;
				private ILogger _logger;
				private IConfiguration _configuration;
				private IWebHostEnvironment hostingEnv;
                private ExternalSystemUtility objExternalSystemUtitlity;
                private string pvar_tenantid="|";
                private string pvar_usersid="";

			    
            [HttpPost()]
            [ActionName("Add_Project")]
            public virtual IActionResult Add_Project([FromBody]ProjectModel model)
            { 
              string message = "";
                
                access_logsdetailsModel obj_access_logsdetailsModel = new access_logsdetailsModel();
                   obj_access_logsdetailsModel.action_method_name="Add_Project";
            try{

            if (ModelState.IsValid)
            {

            	ProjectModelValidator validator = new ProjectModelValidator();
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

		       
                                 

                                
            		                
                                     message = objProjectDAL.Add_Project(model);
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

            	_logger.LogError("ProjectModel - Add_Project , Validation Error :" + message);
            	message = ("Validation Error : " + message);
            }






            }catch(Exception ex){
               message=ex.Message;
               _logger.LogError(ex,"An exception occurred in - Add_Project, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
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
			  [ActionName("getById_Project")]
			  public virtual ProjectModel getById_Project(string Projectid,string loginUserID="")
			  { 
				    ProjectModel objProject = new ProjectModel();
					try
					{
						  objProject = objProjectDAL.getById_Project(Projectid);
					}
					catch (Exception ex)
					{
                         _logger.LogError(ex,"An exception occurred in - getById_Project, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
            
					}
					return objProject;

			  }
			  [HttpPost()]
			  [ActionName("Update_Project")]
			  public virtual IActionResult Update_Project([FromBody]ProjectModel model)
			  { 
				    string message = "";
                   access_logsdetailsModel obj_access_logsdetailsModel = new access_logsdetailsModel();
                   obj_access_logsdetailsModel.action_method_name="Update_Project";

					try{

					if (ModelState.IsValid)
					{

						ProjectModelValidator validator = new ProjectModelValidator();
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

		       
                                 
		       
                                	
							    message = objProjectDAL.Update_Project(model);	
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

						_logger.LogError("ProjectModel - Update_Project, Validation Error :" + message);
					
						//return BadRequest("Validation Error : " + message);
					}






					}catch(Exception ex){
                        
						message=ex.Message;
					    _logger.LogError(ex,"An exception occurred in - Update_Project, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
           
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
            public virtual async Task<string> Remove_Project(string Projectid,string loginUserID="")
			{
					string message ="";
                    access_logsdetailsModel obj_access_logsdetailsModel = new access_logsdetailsModel();
                   obj_access_logsdetailsModel.action_method_name="Remove_Project";

					try{
						
						  var authHeader = HttpContext.Request.Headers["Authorization"][0];
	                        if (authHeader.StartsWith("Bearer "))
	                        {
		                        
		                      
		                      
		                      var token = authHeader.Substring("Bearer ".Length);
		                         
		                        String[] userdetails=obj_External_System_DAL.get_users_by_token(token);
		                        loginUserID=userdetails[0].ToString();
                                obj_access_logsdetailsModel.access_logsid=new Guid(userdetails[1].ToString());
		       
                                 
                        	 message = objProjectDAL.Remove_Project(Projectid,loginUserID);
						    }
	                        else{
		                        message = "Invalid Token";
		                       
	                        }
					 

					}catch(Exception ex){
						message=ex.Message;
                         _logger.LogError(ex,"An exception occurred in - Remove_Project, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
                         
					}
                    if(obj_access_logsdetailsModel.access_logsid !=null)
                    {
                         obj_access_logsdetailsModel.api_response=message.Replace("\"",""); 
                         obj_External_System_DAL.create_access_logs_details(obj_access_logsdetailsModel);
                    }
                 
					return message;

			}
[HttpGet()]
			
			[ActionName("Project_List")]
			public virtual JObject Project_List(string tenantid
,string projectname=""
,string startdate_automatonfrom=""
,string startdate_automatonto=""
,string estimatedenddate_automatonfrom=""
,string estimatedenddate_automatonto=""
,string actualenddate_automatonfrom=""
,string actualenddate_automatonto=""
,string deadline_automatonfrom=""
,string deadline_automatonto=""
,string healthstatus=""
,string projectstatus=""
,string loginUserID="",int? pagesize=100 , int? pagenumber=0,string searchterm="",string  sort_fields = "")
			{
					 
				  	JObject jsonProject = null;
					try
					{
                        tenantid=pvar_tenantid;
						jsonProject = objProjectDAL.Project_List( tenantid
, projectname
, startdate_automatonfrom
, startdate_automatonto
, estimatedenddate_automatonfrom
, estimatedenddate_automatonto
, actualenddate_automatonfrom
, actualenddate_automatonto
, deadline_automatonfrom
, deadline_automatonto
, healthstatus
, projectstatus
,pagesize,pagenumber,searchterm,sort_fields);
					}
					catch (Exception ex)
					{
                             _logger.LogError(ex,"An exception occurred in - Project_List, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
                        
					}
					return jsonProject;

			   }
			   
[HttpGet()]
			
			[ActionName("get_all_Project")]
			public virtual System.Data.DataTable get_all_Project(string tenantid,string searchterm="",string pagesize = "50", string pagenumber = "1",string loginUserID="")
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
				  	DataTable dtProject = new DataTable();
					try
					{
                        tenantid=pvar_tenantid;
						dtProject = objProjectDAL.get_all_Project(tenantid,searchterm,pageSize,pageNumber);
					}
					catch (Exception ex)
					{
                          _logger.LogError(ex,"An exception occurred in - get_all_Project, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
					    
					}
					return dtProject;

			   }
[HttpGet()]
			
			[ActionName("count_of_Project_projectstatus")]
			public virtual System.Data.DataTable count_of_Project_projectstatus(string tenantid
,string projectname=""
,string startdate_automatonfrom=""
,string startdate_automatonto=""
,string estimatedenddate_automatonfrom=""
,string estimatedenddate_automatonto=""
,string actualenddate_automatonfrom=""
,string actualenddate_automatonto=""
,string deadline_automatonfrom=""
,string deadline_automatonto=""
,string healthstatus=""
,string projectstatus=""
)
			{
					 
				  	DataTable dtProject = new DataTable();
					try
					{
                        tenantid=pvar_tenantid;
						dtProject = objProjectDAL.count_of_Project_projectstatus( tenantid
, projectname
, startdate_automatonfrom
, startdate_automatonto
, estimatedenddate_automatonfrom
, estimatedenddate_automatonto
, actualenddate_automatonfrom
, actualenddate_automatonto
, deadline_automatonfrom
, deadline_automatonto
, healthstatus
, projectstatus
);
					}
					catch (Exception ex)
					{
                          _logger.LogError(ex,"An exception occurred in - count_of_Project_projectstatus, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
                         
					}
					return dtProject;

			   }
			   
[HttpGet()]
			  [ActionName("getById_allinfo_Project")]
			  public virtual System.Data.DataTable getById_allinfo_Project(string Projectid)
			  { 
				    DataTable dtProject = new DataTable();
					try
					{
						  dtProject = objProjectDAL.getById_allinfo_Project(Projectid);
					}
					catch (Exception ex)
					{
                         _logger.LogError(ex,"An exception occurred in - getById_allinfo_Project, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
   
					}
					return dtProject;

			  }
[HttpGet()]
							[ActionName("lookup_Project_projectowner")]
							public virtual System.Data.DataTable lookup_Project_projectowner(String tenantid,string loginUserID="")
							{
									DataTable dtProject = new DataTable();
									try
									{   
                                        tenantid=pvar_tenantid;
                                        
										dtProject = objProjectDAL.lookup_Project_projectowner(tenantid);
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_Project_projectowner, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtProject;
							}
[HttpGet()]
							[ActionName("lookup_Project_teammembername")]
							public virtual System.Data.DataTable lookup_Project_teammembername(String tenantid,string loginUserID="")
							{
									DataTable dtProject = new DataTable();
									try
									{   
                                        tenantid=pvar_tenantid;
                                        
										dtProject = objProjectDAL.lookup_Project_teammembername(tenantid);
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_Project_teammembername, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtProject;
							}
[HttpGet()]
							[ActionName("lookup_Project_projecttype")]
							public virtual System.Data.DataTable lookup_Project_projecttype(string loginUserID="")
							{
									DataTable dtProject = new DataTable();
									try
									{   
                                        
                                        
										dtProject = objProjectDAL.lookup_Project_projecttype();
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_Project_projecttype, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtProject;
							}
[HttpGet()]
							[ActionName("lookup_Project_projectcategory")]
							public virtual System.Data.DataTable lookup_Project_projectcategory(string loginUserID="")
							{
									DataTable dtProject = new DataTable();
									try
									{   
                                        
                                        
										dtProject = objProjectDAL.lookup_Project_projectcategory();
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_Project_projectcategory, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtProject;
							}

[HttpGet()]
							[ActionName("lookup_change_Project_projectowner")]
							public virtual System.Data.DataTable lookup_change_Project_projectowner(string ProjectTeamid,string loginUserID="")
							{
									DataTable dtProjectTeam = new DataTable();
									try
									{
										dtProjectTeam = objProjectDAL.lookup_change_Project_projectowner(ProjectTeamid);
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_change_Project_projectowner, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtProjectTeam;
							}





				}


			}
