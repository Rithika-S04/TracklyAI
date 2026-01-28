namespace Admin.Controllers
			{
				using System;
				using System.Data;
				using System.Linq;
				using Microsoft.AspNetCore.Mvc;
				using Newtonsoft.Json;
				using System.Net.Http;
				using System.Net.Http.Formatting;
				using System.Threading.Tasks;
				using System.Net.Http.Headers;
				using Microsoft.Extensions.Options;
				using Microsoft.AspNetCore.Http;
				using System.Collections.Generic;
				using System.IO;
				using Microsoft.AspNetCore.Hosting;
				using System.Net;
				using FluentValidation.Results;
				using TracklyAi.Models;
				using Microsoft.AspNetCore.Mvc.Infrastructure;
				using Microsoft.AspNetCore.HttpOverrides;
                using Microsoft.Extensions.Configuration;
                using Microsoft.Extensions.Logging;
                using System.Threading;
	            using System.Globalization;
                using System.Text.Json;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Authentication;using System.IdentityModel.Tokens.Jwt;
                
                
                
				//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:58:07
				
                
                
                
                
				public class ProjectController : BaseController
				{	 
					private IWebHostEnvironment hostingEnv;
					private IOptions<ApiSettings> _balSettings;
                    private IOptions<MailSettings> _mailSettings;
					private string  url = "";
					private string  baseUrl = "";
                    private string  adminUrl = "";
                    private string  clientUrl = "";
                    private string  accesskey = "";
					private IHttpContextAccessor _accessor;
                    public IConfiguration Configuration { get; }
                    private readonly ILogger<ProjectController> _logger;
                    private static string authProvider = "";
                    
                    StorageUtil util;
					public ProjectController(IConfiguration configuration,IHttpContextAccessor accessor,IOptions<ApiSettings> ApiSettings, IOptions<MailSettings> MailSettings, IWebHostEnvironment env, ILogger<ProjectController> logger):base( configuration)
					{
                        _logger = logger;
						this.hostingEnv = env;
						_balSettings = ApiSettings;
                        _mailSettings = MailSettings;
						url = _balSettings.Value.apiURL;
						baseUrl = _balSettings.Value.baseURL;
                        adminUrl = _balSettings.Value.adminURL;
                        clientUrl = _balSettings.Value.clientURL;
                        accesskey = _balSettings.Value.accesskey;
 
						_accessor = accessor;
                        Configuration = configuration;
                        util = new StorageUtil(configuration);
					}
						 
 
                     public virtual IActionResult audit()
			         {
					        return View();
			         }
	              

					
			  public virtual IActionResult Add_Project()
			  {
					return View();
			  }	
			  [HttpPost()]
			public virtual async Task<string> Add_Project(ProjectModel model, IFormCollection collection)
			{
				string strReturnMessage = "";
				
				try
				{
					ModelState.Remove("Projectid");
					ModelState.Remove("createduser");
                    ModelState.Remove("craftmyapp_actionmethodname");
                    model.craftmyapp_actionmethodname="Add_Project";
					if(HttpContext.Session.GetString("TracklyAiloginUserID") != null)
								model.createduser =new Guid(HttpContext.Session.GetString("TracklyAiloginUserID"));
								else
								return "Session Expired";                    
					
                   
					
			 	    
					 if (ModelState.IsValid)
					 {
							 ProjectModelValidator validator = new ProjectModelValidator();
							 ValidationResult results = validator.Validate(model);
							 if (!results.IsValid)
							 {
								 var errorCollection = string.Join(" | ", results.Errors.Select(e => e.ErrorMessage.Replace("{propertyName}",e.PropertyName)));
								 strReturnMessage = errorCollection.ToString();
								 foreach (var failure in results.Errors)
								 {
									ModelState.AddModelError(failure.PropertyName, failure.ErrorMessage);
								 }
							 }
							 else
							 {
								 model.Projectid =Guid.NewGuid(); 
                                 
                                  
								 
                                 strReturnMessage = await ApiClient.Post_ApiValuesGetString(getHttpClient(),"api/Project/Add_Project", model);
                                    
								 
							 }
					 }
					 else
					 {
							   var errorMessages = ModelState.Where(entry => entry.Value.Errors.Any()).SelectMany(entry => entry.Value.Errors.Select(error => $"{entry.Key}: {error.ErrorMessage}"));
                               var errorCollection = string.Join(" | ", errorMessages);
                               strReturnMessage = errorCollection;
					 }
			 }
			 catch (Exception ex)
			 {
                 
                 _logger.LogError(ex,"An exception occurred in - Project / Add_Project, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
               
				 strReturnMessage = ex.Message;
			 }
		     ViewData["message"] = strReturnMessage;
			 if(strReturnMessage.Replace("\"", "").Contains("201.1")){
				 TempData["message"] = "Success";
				 
                
				return "Success";
			 }
              else if (strReturnMessage.StartsWith("BadRequest", StringComparison.OrdinalIgnoreCase))
			{
				strReturnMessage= strReturnMessage.Replace("\"", "").Replace("BadRequest :","");
				TempData["message"] = strReturnMessage;

				return strReturnMessage;
			}
             else{
				  if(strReturnMessage=="401.1")
				  	 	 strReturnMessage = "Authorization Failed";

				  return strReturnMessage;
			 }
 
		   }

				
			  public virtual async Task<IActionResult> Update_Project(string Projectid)
			  {

                    string redirectTo="";
                    if(HttpContext.Session.GetString("TracklyAirole_JSON") != null){
                            DataTable TracklyAirole_JSON =HttpContext.Session.GetSession<DataTable>("TracklyAiroles");
                            DataView dv = new DataView(TracklyAirole_JSON);
                            dv.RowFilter = "controllername='Project' AND viewname='list'";

                            if(dv.Count  >0){
                                redirectTo = dv[0]["actionmethodname"] as string;
							 
                            }

                            try{
                                     var jsonObjProject = await ApiClient.Get_ApiValues(getHttpClient(), "api/Project/getById_Project?Projectid="+Projectid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
                                if(jsonObjProject.Length > 2)
                                {
                                  
                                    var model = JsonConvert.DeserializeObject<ProjectModel>(jsonObjProject);


                
                                     
                                    return View("Add_Project", model);
                                }
                                else
                                {
                    
                                    TempData["message"] = "Data Not Found - Contact Administrator";
                                    return RedirectToAction(redirectTo);
						 
                                }

                            }catch(Exception ex){
                               _logger.LogError(ex,"An exception occurred in - Project / Update_Project, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
              
                                TempData["errMessage"] = "Error while fetching data - Contact Administrator";
                                return RedirectToAction(redirectTo);
                            }

                    }
                    TempData["errMessage"] = "Session Expired";
                    return RedirectToAction("Logout", "users");
                }	
			  [HttpPost()]
				public virtual async Task<string> Update_Project(ProjectModel model, IFormCollection collection)
				{
					string strReturnMessage = "";
					try
					{
							ModelState.Remove("Projectid");
                            ModelState.Remove("craftmyapp_actionmethodname");
                             model.craftmyapp_actionmethodname="Update_Project";
							
							
							if(HttpContext.Session.GetString("TracklyAiloginUserID") != null)
					model.modifieduser =new Guid(HttpContext.Session.GetString("TracklyAiloginUserID"));
					else
					return "Session Expired";
							
                            
                            
							if (ModelState.IsValid)
							{
									ProjectModelValidator validator = new ProjectModelValidator();
									ValidationResult results = validator.Validate(model);
									if (!results.IsValid)
									{
										var errorCollection = string.Join(" | ", results.Errors.Select(e => e.ErrorMessage.Replace("{propertyName}",e.PropertyName)));
										strReturnMessage = errorCollection.ToString();
										foreach (var failure in results.Errors)
										{
											ModelState.AddModelError(failure.PropertyName, failure.ErrorMessage);
										}
									}
									else
									{
                                        
										
                                        
                                        
                                        strReturnMessage = await ApiClient.Post_ApiValuesGetString(getHttpClient(),"api/Project/Update_Project", model);
 									}
							}
							else
							{
									var errorMessages = ModelState.Where(entry => entry.Value.Errors.Any()).SelectMany(entry => entry.Value.Errors.Select(error => $"{entry.Key}: {error.ErrorMessage}"));
                               var errorCollection = string.Join(" | ", errorMessages);
                               strReturnMessage = errorCollection;
							}
					}
					catch (Exception ex)
					{
                      _logger.LogError(ex,"An exception occurred in - Project / Update_Project, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
              
						strReturnMessage = ex.Message;
					}
					ViewData["message"] = strReturnMessage;
					    if(strReturnMessage.Replace("\"", "")=="201.1"){
							TempData["message"] = "Success";
							
							return "Success";
						}
                        else if (strReturnMessage.StartsWith("BadRequest", StringComparison.OrdinalIgnoreCase))
			{
				strReturnMessage= strReturnMessage.Replace("\"", "").Replace("BadRequest :","");
				TempData["message"] = strReturnMessage;

				return strReturnMessage;
			}
                         else{
							if(strReturnMessage=="401.1")
									strReturnMessage = "Authorization Failed";

							return strReturnMessage;
						}
		
				}
public virtual async Task<IActionResult> Remove_Project(string Projectid)
			{
				string message = "";
				try
				{
						message = await ApiClient.Get_ApiValues(getHttpClient(), "api/Project/Remove_Project?Projectid="+Projectid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
						 if(message.Replace("\"","").Contains("201.1"))
						{
							TempData["message"] = "Success";

						}else{
							TempData["errMessage"] = message.Replace("\"","");
						}
						
				
				
				}
				catch (Exception ex)
				{
                     _logger.LogError(ex,"An exception occurred in - Project / Remove_Project, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
              
                
					 TempData["errMessage"] = ex.Message;
					 message = ex.Message;
				}

				string redirectTo="";
						if(HttpContext.Session.GetString("TracklyAirole_JSON") != null){
					DataTable TracklyAirole_JSON =HttpContext.Session.GetSession<DataTable>("TracklyAiroles");
						 DataView dv = new DataView(TracklyAirole_JSON);
						 dv.RowFilter = "controllername='Project' AND viewname='list'";

						if(dv.Count  >0){
						    redirectTo = dv[0]["actionmethodname"] as string;
							 
						}

					}
				
				return RedirectToAction(redirectTo);
			}

                                        public virtual IActionResult Detail_Project()
                                        {
                                            return View();
                                        }

			        public virtual IActionResult Project_List()
			        {
				        return View();
			        }
			        	
			        [HttpGet()]
			        public virtual async Task<string> get_Project_List(string tenantid
,string projectname
,string startdate_automatonfrom
,string startdate_automatonto
,string estimatedenddate_automatonfrom
,string estimatedenddate_automatonto
,string actualenddate_automatonfrom
,string actualenddate_automatonto
,string deadline_automatonfrom
,string deadline_automatonto
,string healthstatus
,string projectstatus
, int? pagesize=100 , int? pagenumber=0,string searchterm="",string sortFieldsJson="")
			        {
				        
				        return await ApiClient.Get_ApiValues(getHttpClient(), "api/Project/Project_List?tenantid="+tenantid+"&projectname="+projectname+"&startdate_automatonfrom="+startdate_automatonfrom+"&startdate_automatonto="+startdate_automatonto+"&estimatedenddate_automatonfrom="+estimatedenddate_automatonfrom+"&estimatedenddate_automatonto="+estimatedenddate_automatonto+"&actualenddate_automatonfrom="+actualenddate_automatonfrom+"&actualenddate_automatonto="+actualenddate_automatonto+"&deadline_automatonfrom="+deadline_automatonfrom+"&deadline_automatonto="+deadline_automatonto+"&healthstatus="+healthstatus+"&projectstatus="+projectstatus+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID")
+ "&pagesize=" + pagesize + "&pagenumber="+ pagenumber + "&searchterm="+ searchterm + "&sort_fields=" + sortFieldsJson);
			        }
			          
											[HttpGet()]
											public virtual async Task<string> get_all_ProjectTeam(string tenantid)
											{
											 
											return await ApiClient.Get_ApiValues(getHttpClient(), "api/ProjectTeam/get_all_ProjectTeam?tenantid="+tenantid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
											}
											 
											[HttpGet()]
											public virtual async Task<string> get_all_users(string tenantid)
											{
											 
											return await ApiClient.Get_ApiValues(getHttpClient(), "api/users/get_all_users?tenantid="+tenantid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
											}
											 
											[HttpGet()]
											public virtual async Task<string> get_all_ProjectType(string tenantid)
											{
											 
											return await ApiClient.Get_ApiValues(getHttpClient(), "api/ProjectType/get_all_ProjectType?tenantid="+tenantid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
											}
											 
											[HttpGet()]
											public virtual async Task<string> get_all_ProjectCategory(string tenantid)
											{
											 
											return await ApiClient.Get_ApiValues(getHttpClient(), "api/ProjectCategory/get_all_ProjectCategory?tenantid="+tenantid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
											}
											

			 
			[HttpGet()]
			public virtual async Task<string> count_of_Project_projectstatus(string tenantid
,string projectname
,string startdate_automatonfrom
,string startdate_automatonto
,string estimatedenddate_automatonfrom
,string estimatedenddate_automatonto
,string actualenddate_automatonfrom
,string actualenddate_automatonto
,string deadline_automatonfrom
,string deadline_automatonto
,string healthstatus
,string projectstatus
)
			{
				
				return await ApiClient.Get_ApiValues(getHttpClient(), "api/Project/count_of_Project_projectstatus?tenantid="+tenantid+"&projectname="+projectname+"&startdate_automatonfrom="+startdate_automatonfrom+"&startdate_automatonto="+startdate_automatonto+"&estimatedenddate_automatonfrom="+estimatedenddate_automatonfrom+"&estimatedenddate_automatonto="+estimatedenddate_automatonto+"&actualenddate_automatonfrom="+actualenddate_automatonfrom+"&actualenddate_automatonto="+actualenddate_automatonto+"&deadline_automatonfrom="+deadline_automatonfrom+"&deadline_automatonto="+deadline_automatonto+"&healthstatus="+healthstatus+"&projectstatus="+projectstatus+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID")
);
			}
			 

				
			  public virtual async Task<string> getById_allinfo_Project(string Projectid)
			  {
					return await ApiClient.Get_ApiValues(getHttpClient(), "api/Project/getById_allinfo_Project?Projectid="+Projectid);
					 
			  }
[HttpGet()]
			    public virtual async Task<string> lookup_Project_projectowner(String tenantid)
			    {
                    
				    return await ApiClient.Get_ApiValues(getHttpClient(), "api/Project/lookup_Project_projectowner?tenantid="+tenantid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
			    }
[HttpGet()]
			    public virtual async Task<string> lookup_Project_teammembername(String tenantid)
			    {
                    
				    return await ApiClient.Get_ApiValues(getHttpClient(), "api/Project/lookup_Project_teammembername?tenantid="+tenantid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
			    }
[HttpGet()]
			    public virtual async Task<string> lookup_Project_projecttype()
			    {
                    
				    return await ApiClient.Get_ApiValues(getHttpClient(), "api/Project/lookup_Project_projecttype?loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
			    }
[HttpGet()]
			    public virtual async Task<string> lookup_Project_projectcategory()
			    {
                    
				    return await ApiClient.Get_ApiValues(getHttpClient(), "api/Project/lookup_Project_projectcategory?loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
			    }



[HttpGet()]
			public virtual async Task<string> lookup_change_Project_projectowner(string ProjectTeamid)
			{
				return await ApiClient.Get_ApiValues(getHttpClient(), "api/Project/lookup_change_Project_projectowner?ProjectTeamid="+ProjectTeamid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
			}



                    
                     
                        

				}


			}
