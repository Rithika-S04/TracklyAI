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
                
                
                
				//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:45:41
				
                
                
                
                
				public class TaskController : BaseController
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
                    private readonly ILogger<TaskController> _logger;
                    private static string authProvider = "";
                    
                    StorageUtil util;
					public TaskController(IConfiguration configuration,IHttpContextAccessor accessor,IOptions<ApiSettings> ApiSettings, IOptions<MailSettings> MailSettings, IWebHostEnvironment env, ILogger<TaskController> logger):base( configuration)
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
	              

					
				
			  public virtual async Task<string> getById_bugdetails(string Taskid)
			  {
					return await ApiClient.Get_ApiValues(getHttpClient(), "api/Task/getById_bugdetails?Taskid="+Taskid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
					 
			  }


				
			  public virtual async Task<string> getById_supportdetails(string Taskid)
			  {
					return await ApiClient.Get_ApiValues(getHttpClient(), "api/Task/getById_supportdetails?Taskid="+Taskid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
					 
			  }


				
			  public virtual async Task<string> getById_checklist(string Taskid)
			  {
					return await ApiClient.Get_ApiValues(getHttpClient(), "api/Task/getById_checklist?Taskid="+Taskid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
					 
			  }


			  public virtual IActionResult Add_Task()
			  {
					return View();
			  }	
			  [HttpPost()]
			public virtual async Task<string> Add_Task(TaskModel model, IFormCollection collection)
			{
				string strReturnMessage = "";
				
				try
				{
					ModelState.Remove("Taskid");
					ModelState.Remove("createduser");
                    ModelState.Remove("craftmyapp_actionmethodname");
                    model.craftmyapp_actionmethodname="Add_Task";
					if(HttpContext.Session.GetString("TracklyAiloginUserID") != null)
								model.createduser =new Guid(HttpContext.Session.GetString("TracklyAiloginUserID"));
								else
								return "Session Expired";
					ModelState.Remove("attachment");

					model.notifyuser = collection["notifyuser"];
model.linkedtask = collection["linkedtask"];
model.dependenttask = collection["dependenttask"];

			 	    model.attachment = collection["attachment_existing"];

					 if (ModelState.IsValid)
					 {
							 TaskModelValidator validator = new TaskModelValidator();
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
								 model.Taskid =Guid.NewGuid(); 
                                 
								 var files = Request.Form.Files;
foreach (var file in files) 
{
var filename = ContentDispositionHeaderValue
.Parse(file.ContentDisposition)
.FileName
.Trim('"'); 
string fileExtention = "." + filename.Split('.').Last(); 
Random rnd = new Random();
string uploadFileName = System.Text.RegularExpressions.Regex.Replace(filename.Split('.').First(), @"[^0-9a-zA-Z_.]+", "").Replace(" ", String.Empty)+"_"+"Task_" +rnd.Next(1, 10000).ToString() + DateTime.Now.ToString("ddMMyyHHmmss")+ fileExtention;
if (fileExtention != ".")
{
Stream stream = file.OpenReadStream();
string fileURL=await util.fileSystem.UploadFileAsync(stream, Configuration.GetSection("AzureBlobStorageSetttings:folderName").Value, uploadFileName);
if (file.Name == "attachment")
{
uploadFileName = "|" + fileURL +"|";
model.attachment +=  uploadFileName ;
}
string row_id_bugdetails_issuescreenshort = file.Name.Replace("bugdetails_issuescreenshort_cma_uploader", "");
if (file.Name == "bugdetails_issuescreenshort_cma_uploader"+row_id_bugdetails_issuescreenshort)
{
var dependent_model = (from x in model.bugdetails.OfType<Task_bugdetailsModel>() where x.cma_client_row_id == row_id_bugdetails_issuescreenshort select x).FirstOrDefault();
                                        dependent_model.issuescreenshort += "|" + uploadFileName + "|";
}
string row_id_supportdetails_attachement = file.Name.Replace("supportdetails_attachement_cma_uploader", "");
if (file.Name == "supportdetails_attachement_cma_uploader"+row_id_supportdetails_attachement)
{
var dependent_model = (from x in model.supportdetails.OfType<Task_supportdetailsModel>() where x.cma_client_row_id == row_id_supportdetails_attachement select x).FirstOrDefault();
                                        dependent_model.attachement += "|" + uploadFileName + "|";
}
}
}

                                 strReturnMessage = await ApiClient.Post_ApiValuesGetString(getHttpClient(),"api/Task/Add_Task", model);
                                    
								 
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
                 
                 _logger.LogError(ex,"An exception occurred in - Task / Add_Task, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
               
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

				
			  public virtual async Task<IActionResult> Update_Task(string Taskid)
			  {

                    string redirectTo="";
                    if(HttpContext.Session.GetString("TracklyAirole_JSON") != null){
                            DataTable TracklyAirole_JSON =HttpContext.Session.GetSession<DataTable>("TracklyAiroles");
                            DataView dv = new DataView(TracklyAirole_JSON);
                            dv.RowFilter = "controllername='Task' AND viewname='list'";

                            if(dv.Count  >0){
                                redirectTo = dv[0]["actionmethodname"] as string;
							 
                            }

                            try{
                                     var jsonObjTask = await ApiClient.Get_ApiValues(getHttpClient(), "api/Task/getById_Task?Taskid="+Taskid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
                                if(jsonObjTask.Length > 2)
                                {
                                  
                                    var model = JsonConvert.DeserializeObject<TaskModel>(jsonObjTask);


                
                                     
                                    return View(model);
                                }
                                else
                                {
                    
                                    TempData["message"] = "Data Not Found - Contact Administrator";
                                    return RedirectToAction(redirectTo);
						 
                                }

                            }catch(Exception ex){
                               _logger.LogError(ex,"An exception occurred in - Task / Update_Task, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
              
                                TempData["errMessage"] = "Error while fetching data - Contact Administrator";
                                return RedirectToAction(redirectTo);
                            }

                    }
                    TempData["errMessage"] = "Session Expired";
                    return RedirectToAction("Logout", "users");
                }	
			  [HttpPost()]
				public virtual async Task<string> Update_Task(TaskModel model, IFormCollection collection)
				{
					string strReturnMessage = "";
					try
					{
							ModelState.Remove("Taskid");
                            ModelState.Remove("craftmyapp_actionmethodname");
                             model.craftmyapp_actionmethodname="Update_Task";
							
							
							if(HttpContext.Session.GetString("TracklyAiloginUserID") != null)
					model.modifieduser =new Guid(HttpContext.Session.GetString("TracklyAiloginUserID"));
					else
					return "Session Expired";
							model.notifyuser = collection["notifyuser"];
model.linkedtask = collection["linkedtask"];
model.dependenttask = collection["dependenttask"];

                            model.attachment = collection["attachment_existing"];

                            
							if (ModelState.IsValid)
							{
									TaskModelValidator validator = new TaskModelValidator();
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
                                        
										var files = Request.Form.Files;
foreach (var file in files) 
{
var filename = ContentDispositionHeaderValue
.Parse(file.ContentDisposition)
.FileName
.Trim('"'); 
string fileExtention = "." + filename.Split('.').Last(); 
Random rnd = new Random();
string uploadFileName = System.Text.RegularExpressions.Regex.Replace(filename.Split('.').First(), @"[^0-9a-zA-Z_.]+", "").Replace(" ", String.Empty)+"_"+"Task_" +rnd.Next(1, 10000).ToString() + DateTime.Now.ToString("ddMMyyHHmmss")+ fileExtention;
if (fileExtention != ".")
{
Stream stream = file.OpenReadStream();
string fileURL=await util.fileSystem.UploadFileAsync(stream, Configuration.GetSection("AzureBlobStorageSetttings:folderName").Value, uploadFileName);
if (file.Name == "attachment")
{
uploadFileName = "|" + fileURL +"|";
model.attachment +=  uploadFileName ;
}
string row_id_bugdetails_issuescreenshort = file.Name.Replace("bugdetails_issuescreenshort_cma_uploader", "");
if (file.Name == "bugdetails_issuescreenshort_cma_uploader"+row_id_bugdetails_issuescreenshort)
{
var dependent_model = (from x in model.bugdetails.OfType<Task_bugdetailsModel>() where x.cma_client_row_id == row_id_bugdetails_issuescreenshort select x).FirstOrDefault();
                                        dependent_model.issuescreenshort += "|" + uploadFileName + "|";
}
string row_id_supportdetails_attachement = file.Name.Replace("supportdetails_attachement_cma_uploader", "");
if (file.Name == "supportdetails_attachement_cma_uploader"+row_id_supportdetails_attachement)
{
var dependent_model = (from x in model.supportdetails.OfType<Task_supportdetailsModel>() where x.cma_client_row_id == row_id_supportdetails_attachement select x).FirstOrDefault();
                                        dependent_model.attachement += "|" + uploadFileName + "|";
}
}
}

                                        
                                        
                                        strReturnMessage = await ApiClient.Post_ApiValuesGetString(getHttpClient(),"api/Task/Update_Task", model);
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
                      _logger.LogError(ex,"An exception occurred in - Task / Update_Task, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
              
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
public virtual async Task<IActionResult> Remove_Task(string Taskid)
			{
				string message = "";
				try
				{
						message = await ApiClient.Get_ApiValues(getHttpClient(), "api/Task/Remove_Task?Taskid="+Taskid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
						 if(message.Replace("\"","").Contains("201.1"))
						{
							TempData["message"] = "Success";

						}else{
							TempData["errMessage"] = message.Replace("\"","");
						}
						
				
				
				}
				catch (Exception ex)
				{
                     _logger.LogError(ex,"An exception occurred in - Task / Remove_Task, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
              
                
					 TempData["errMessage"] = ex.Message;
					 message = ex.Message;
				}

				string redirectTo="";
						if(HttpContext.Session.GetString("TracklyAirole_JSON") != null){
					DataTable TracklyAirole_JSON =HttpContext.Session.GetSession<DataTable>("TracklyAiroles");
						 DataView dv = new DataView(TracklyAirole_JSON);
						 dv.RowFilter = "controllername='Task' AND viewname='list'";

						if(dv.Count  >0){
						    redirectTo = dv[0]["actionmethodname"] as string;
							 
						}

					}
				
				return RedirectToAction(redirectTo);
			}

                                        public virtual IActionResult Detail_Task()
                                        {
                                            return View();
                                        }

			        public virtual IActionResult Custom_Task_List()
			        {
				        return View();
			        }
			        	
			        [HttpGet()]
			        public virtual async Task<string> get_Custom_Task_List(string tenantid
,string startdate_automatonfrom
,string startdate_automatonto
,string duedate_automatonfrom
,string duedate_automatonto
,string priority
,string taskstatus
, int? pagesize=100 , int? pagenumber=0,string searchterm="",string sortFieldsJson="")
			        {
				        
				        return await ApiClient.Get_ApiValues(getHttpClient(), "api/Task/Custom_Task_List?tenantid="+tenantid+"&startdate_automatonfrom="+startdate_automatonfrom+"&startdate_automatonto="+startdate_automatonto+"&duedate_automatonfrom="+duedate_automatonfrom+"&duedate_automatonto="+duedate_automatonto+"&priority="+priority+"&taskstatus="+taskstatus+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID")
+ "&pagesize=" + pagesize + "&pagenumber="+ pagenumber + "&searchterm="+ searchterm + "&sort_fields=" + sortFieldsJson);
			        }
			          
											[HttpGet()]
											public virtual async Task<string> get_all_Project(string tenantid,string searchterm, string pagesize="1000", string pagenumber="1")
											{
											 
											return await ApiClient.Get_ApiValues(getHttpClient(), "api/Project/get_all_Project?tenantid="+tenantid+"&searchterm="+searchterm+"&pagesize="+pagesize+"&pagenumber="+pagenumber+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
											}
											 
											[HttpGet()]
											public virtual async Task<string> get_all_Modules(string tenantid,string searchterm, string pagesize="1000", string pagenumber="1")
											{
											 
											return await ApiClient.Get_ApiValues(getHttpClient(), "api/Modules/get_all_Modules?tenantid="+tenantid+"&searchterm="+searchterm+"&pagesize="+pagesize+"&pagenumber="+pagenumber+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
											}
											 
											[HttpGet()]
											public virtual async Task<string> get_all_TaskType(string tenantid)
											{
											 
											return await ApiClient.Get_ApiValues(getHttpClient(), "api/TaskType/get_all_TaskType?tenantid="+tenantid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
											}
											 
											[HttpGet()]
											public virtual async Task<string> get_all_users(string tenantid)
											{
											 
											return await ApiClient.Get_ApiValues(getHttpClient(), "api/users/get_all_users?tenantid="+tenantid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
											}
											 
											[HttpGet()]
											public virtual async Task<string> get_all_Task(string tenantid,string searchterm, string pagesize="1000", string pagenumber="1")
											{
											 
											return await ApiClient.Get_ApiValues(getHttpClient(), "api/Task/get_all_Task?tenantid="+tenantid+"&searchterm="+searchterm+"&pagesize="+pagesize+"&pagenumber="+pagenumber+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
											}
											

			 
			[HttpGet()]
			public virtual async Task<string> count_of_Task_taskstatus(string tenantid
,string startdate_automatonfrom
,string startdate_automatonto
,string duedate_automatonfrom
,string duedate_automatonto
,string priority
,string taskstatus
)
			{
				
				return await ApiClient.Get_ApiValues(getHttpClient(), "api/Task/count_of_Task_taskstatus?tenantid="+tenantid+"&startdate_automatonfrom="+startdate_automatonfrom+"&startdate_automatonto="+startdate_automatonto+"&duedate_automatonfrom="+duedate_automatonfrom+"&duedate_automatonto="+duedate_automatonto+"&priority="+priority+"&taskstatus="+taskstatus+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID")
);
			}
			 

			        public virtual IActionResult Task_List()
			        {
				        return View();
			        }
			        	
			        [HttpGet()]
			        public virtual async Task<string> get_Task_List(string tenantid
,string project
,string projectmodule
,string startdate_automatonfrom
,string startdate_automatonto
,string duedate_automatonfrom
,string duedate_automatonto
,string priority
,string taskstatus
, int? pagesize=100 , int? pagenumber=0,string searchterm="",string sortFieldsJson="")
			        {
				        
				        return await ApiClient.Get_ApiValues(getHttpClient(), "api/Task/Task_List?tenantid="+tenantid+"&project="+project+"&projectmodule="+projectmodule+"&startdate_automatonfrom="+startdate_automatonfrom+"&startdate_automatonto="+startdate_automatonto+"&duedate_automatonfrom="+duedate_automatonfrom+"&duedate_automatonto="+duedate_automatonto+"&priority="+priority+"&taskstatus="+taskstatus+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID")
+ "&pagesize=" + pagesize + "&pagenumber="+ pagenumber + "&searchterm="+ searchterm + "&sort_fields=" + sortFieldsJson);
			        }
			         

			 
			[HttpGet()]
			public virtual async Task<string> count_of_Task_project(string tenantid
,string project
,string projectmodule
,string startdate_automatonfrom
,string startdate_automatonto
,string duedate_automatonfrom
,string duedate_automatonto
,string priority
,string taskstatus
)
			{
				
				return await ApiClient.Get_ApiValues(getHttpClient(), "api/Task/count_of_Task_project?tenantid="+tenantid+"&project="+project+"&projectmodule="+projectmodule+"&startdate_automatonfrom="+startdate_automatonfrom+"&startdate_automatonto="+startdate_automatonto+"&duedate_automatonfrom="+duedate_automatonfrom+"&duedate_automatonto="+duedate_automatonto+"&priority="+priority+"&taskstatus="+taskstatus+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID")
);
			}
			 

				
			  public virtual async Task<string> getById_allinfo_Task(string Taskid)
			  {
					return await ApiClient.Get_ApiValues(getHttpClient(), "api/Task/getById_allinfo_Task?Taskid="+Taskid);
					 
			  }
[HttpGet()]
                    public virtual async Task<string> lookup_Task_project(String tenantid,string searchterm, int? pagesize, int? pagenumber)
                    {
                        
                        return await ApiClient.Get_ApiValues(getHttpClient(), "api/Task/lookup_Task_project?tenantid="+tenantid+"&searchterm="+searchterm+"&pagesize="+pagesize+"&pagenumber="+pagenumber+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
                    }
[HttpGet()]
                    public virtual async Task<string> lookup_Task_projectmodule(String tenantid,String project,string searchterm, int? pagesize, int? pagenumber)
                    {
                        
                        return await ApiClient.Get_ApiValues(getHttpClient(), "api/Task/lookup_Task_projectmodule?tenantid="+tenantid+"&project="+project+"&searchterm="+searchterm+"&pagesize="+pagesize+"&pagenumber="+pagenumber+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
                    }
[HttpGet()]
			    public virtual async Task<string> lookup_Task_tasktype()
			    {
                    
				    return await ApiClient.Get_ApiValues(getHttpClient(), "api/Task/lookup_Task_tasktype?loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
			    }
[HttpGet()]
			    public virtual async Task<string> lookup_Task_owner(String tenantid)
			    {
                    
				    return await ApiClient.Get_ApiValues(getHttpClient(), "api/Task/lookup_Task_owner?tenantid="+tenantid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
			    }
[HttpGet()]
			    public virtual async Task<string> lookup_Task_notifyuser(String tenantid)
			    {
                    
				    return await ApiClient.Get_ApiValues(getHttpClient(), "api/Task/lookup_Task_notifyuser?tenantid="+tenantid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
			    }

[HttpGet()]
                        public virtual async Task<string> lookup_Task_bugdetails_bug(String tenantid,string searchterm, int? pagesize, int? pagenumber)
                        {
                        return await ApiClient.Get_ApiValues(getHttpClient(), "api/Task/lookup_Task_bugdetails_bug?tenantid="+tenantid+"&searchterm="+searchterm+"&pagesize="+pagesize+"&pagenumber="+pagenumber+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
                        }
[HttpGet()]
                        public virtual async Task<string> lookup_Task_bugdetails_modules(String tenantid,string searchterm, int? pagesize, int? pagenumber)
                        {
                        return await ApiClient.Get_ApiValues(getHttpClient(), "api/Task/lookup_Task_bugdetails_modules?tenantid="+tenantid+"&searchterm="+searchterm+"&pagesize="+pagesize+"&pagenumber="+pagenumber+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
                        }
[HttpGet()]
                        public virtual async Task<string> lookup_Task_bugdetails_reportedby(String tenantid)
                        {
                            return await ApiClient.Get_ApiValues(getHttpClient(), "api/Task/lookup_Task_bugdetails_reportedby?tenantid="+tenantid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
                        }
[HttpGet()]
                        public virtual async Task<string> lookup_Task_supportdetails_support(String tenantid,string searchterm, int? pagesize, int? pagenumber)
                        {
                        return await ApiClient.Get_ApiValues(getHttpClient(), "api/Task/lookup_Task_supportdetails_support?tenantid="+tenantid+"&searchterm="+searchterm+"&pagesize="+pagesize+"&pagenumber="+pagenumber+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
                        }
[HttpGet()]
                        public virtual async Task<string> lookup_Task_supportdetails_project(String tenantid,string searchterm, int? pagesize, int? pagenumber)
                        {
                        return await ApiClient.Get_ApiValues(getHttpClient(), "api/Task/lookup_Task_supportdetails_project?tenantid="+tenantid+"&searchterm="+searchterm+"&pagesize="+pagesize+"&pagenumber="+pagenumber+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
                        }
[HttpGet()]
                        public virtual async Task<string> lookup_Task_checklist_assignedto(String tenantid)
                        {
                            return await ApiClient.Get_ApiValues(getHttpClient(), "api/Task/lookup_Task_checklist_assignedto?tenantid="+tenantid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
                        }

[HttpGet()]
			    public virtual async Task<string> lookup_Task_support(String tenantid,String projectmodule,String project)
			    {
				    return await ApiClient.Get_ApiValues(getHttpClient(), "api/Task/lookup_Task_support?tenantid="+tenantid+"&projectmodule="+projectmodule+"&project="+project+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
			    } 
                            [HttpGet()]
                            public virtual async Task<string> get_all_SupportRequest(string tenantid,string searchterm, string pagesize="1000", string pagenumber="1")
                            {

                                return await ApiClient.Get_ApiValues(getHttpClient(), "api/SupportRequest/get_all_SupportRequest?tenantid="+tenantid+"&searchterm="+searchterm+"&pagesize="+pagesize+"&pagenumber="+pagenumber+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
                            }
                            
[HttpGet()]
			    public virtual async Task<string> lookup_Task_bug(String tenantid,String reportedby,String modules,String project)
			    {
				    return await ApiClient.Get_ApiValues(getHttpClient(), "api/Task/lookup_Task_bug?tenantid="+tenantid+"&reportedby="+reportedby+"&modules="+modules+"&project="+project+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
			    } 
                            [HttpGet()]
                            public virtual async Task<string> get_all_Bug(string tenantid,string searchterm, string pagesize="1000", string pagenumber="1")
                            {

                                return await ApiClient.Get_ApiValues(getHttpClient(), "api/Bug/get_all_Bug?tenantid="+tenantid+"&searchterm="+searchterm+"&pagesize="+pagesize+"&pagenumber="+pagenumber+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
                            }
                            

[HttpGet()]
			public virtual async Task<string> lookup_change_Task_projectmodule(string Modulesid)
			{
				return await ApiClient.Get_ApiValues(getHttpClient(), "api/Task/lookup_change_Task_projectmodule?Modulesid="+Modulesid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
			}
[HttpGet()]
			public virtual async Task<string> lookup_change_Task_project(string Projectid)
			{
				return await ApiClient.Get_ApiValues(getHttpClient(), "api/Task/lookup_change_Task_project?Projectid="+Projectid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
			}

[HttpGet()]
			public virtual async Task<string> lookup_change_supportdetails_Task_project(string Projectid)
			{
				return await ApiClient.Get_ApiValues(getHttpClient(), "api/Task/lookup_change_supportdetails_Task_project?Projectid="+Projectid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
			}
[HttpGet()]
			public virtual async Task<string> lookup_change_supportdetails_Task_support(string SupportRequestid)
			{
				return await ApiClient.Get_ApiValues(getHttpClient(), "api/Task/lookup_change_supportdetails_Task_support?SupportRequestid="+SupportRequestid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
			}
[HttpGet()]
			public virtual async Task<string> lookup_change_bugdetails_Task_modules(string Modulesid)
			{
				return await ApiClient.Get_ApiValues(getHttpClient(), "api/Task/lookup_change_bugdetails_Task_modules?Modulesid="+Modulesid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
			}
[HttpGet()]
			public virtual async Task<string> lookup_change_bugdetails_Task_bug(string Bugid)
			{
				return await ApiClient.Get_ApiValues(getHttpClient(), "api/Task/lookup_change_bugdetails_Task_bug?Bugid="+Bugid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
			}


                    
                     
                        

				}


			}
