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
                
                
                
				//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:00:21
				
                
                
                
                
				public class TaskBreakdownController : BaseController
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
                    private readonly ILogger<TaskBreakdownController> _logger;
                    private static string authProvider = "";
                    
                    StorageUtil util;
					public TaskBreakdownController(IConfiguration configuration,IHttpContextAccessor accessor,IOptions<ApiSettings> ApiSettings, IOptions<MailSettings> MailSettings, IWebHostEnvironment env, ILogger<TaskBreakdownController> logger):base( configuration)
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
	              

					
				
			  public virtual async Task<string> getById_task(string TaskBreakdownid)
			  {
					return await ApiClient.Get_ApiValues(getHttpClient(), "api/TaskBreakdown/getById_task?TaskBreakdownid="+TaskBreakdownid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
					 
			  }


				
			  public virtual async Task<string> getById_breakdownandestimation(string TaskBreakdownid)
			  {
					return await ApiClient.Get_ApiValues(getHttpClient(), "api/TaskBreakdown/getById_breakdownandestimation?TaskBreakdownid="+TaskBreakdownid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
					 
			  }


			  public virtual IActionResult Add_Task_Breakdown()
			  {
					return View();
			  }	
			  [HttpPost()]
			public virtual async Task<string> Add_Task_Breakdown(TaskBreakdownModel model, IFormCollection collection)
			{
				string strReturnMessage = "";
				
				try
				{
					ModelState.Remove("TaskBreakdownid");
					ModelState.Remove("createduser");
                    ModelState.Remove("craftmyapp_actionmethodname");
                    model.craftmyapp_actionmethodname="Add_Task_Breakdown";
					if(HttpContext.Session.GetString("TracklyAiloginUserID") != null)
								model.createduser =new Guid(HttpContext.Session.GetString("TracklyAiloginUserID"));
								else
								return "Session Expired";                    
					ModelState.Remove("attachment");

                   
					
			 	    
					 if (ModelState.IsValid)
					 {
							 TaskBreakdownModelValidator validator = new TaskBreakdownModelValidator();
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
								 model.TaskBreakdownid =Guid.NewGuid(); 
                                 model.attachment = collection["attachment_existing"];

                                  var files = Request.Form.Files;
foreach (var file in files) 
{
var filename = ContentDispositionHeaderValue
.Parse(file.ContentDisposition)
.FileName
.Trim('"'); 
string fileExtention = "." + filename.Split('.').Last(); 
Random rnd = new Random();
string uploadFileName = System.Text.RegularExpressions.Regex.Replace(filename.Split('.').First(), @"[^0-9a-zA-Z_.]+", "").Replace(" ", String.Empty)+"_"+"TaskBreakdown_" +rnd.Next(1, 10000).ToString() + DateTime.Now.ToString("ddMMyyHHmmss")+ fileExtention;
if (fileExtention != ".")
{
Stream stream = file.OpenReadStream();
string fileURL=await util.fileSystem.UploadFileAsync(stream, Configuration.GetSection("AzureBlobStorageSetttings:folderName").Value, uploadFileName);
if (file.Name == "attachment")
{
uploadFileName = "|" + fileURL +"|";
model.attachment +=  uploadFileName ;
}
}
}

								 
                                 strReturnMessage = await ApiClient.Post_ApiValuesGetString(getHttpClient(),"api/TaskBreakdown/Add_Task_Breakdown", model);
                                    
								 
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
                 
                 _logger.LogError(ex,"An exception occurred in - TaskBreakdown / Add_Task_Breakdown, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
               
				 strReturnMessage = ex.Message;
			 }
		     ViewData["message"] = strReturnMessage;
			 if(strReturnMessage.Replace("\"", "").Contains("201.1")){
				 TempData["message"] = "Success";
				 MailSender maillog = new MailSender();
                    bool mailsent = await maillog.sendNotification("TaskBreakdown"
                    , "ReadyForReview"
                    , model.TaskBreakdownid.ToString()
                    , _mailSettings
                    , model.createduser.ToString()
                    , client);
                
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

				
			  public virtual async Task<IActionResult> Update_Task_Breakdown(string TaskBreakdownid)
			  {

                    string redirectTo="";
                    if(HttpContext.Session.GetString("TracklyAirole_JSON") != null){
                            DataTable TracklyAirole_JSON =HttpContext.Session.GetSession<DataTable>("TracklyAiroles");
                            DataView dv = new DataView(TracklyAirole_JSON);
                            dv.RowFilter = "controllername='TaskBreakdown' AND viewname='list'";

                            if(dv.Count  >0){
                                redirectTo = dv[0]["actionmethodname"] as string;
							 
                            }

                            try{
                                     var jsonObjTaskBreakdown = await ApiClient.Get_ApiValues(getHttpClient(), "api/TaskBreakdown/getById_TaskBreakdown?TaskBreakdownid="+TaskBreakdownid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
                                if(jsonObjTaskBreakdown.Length > 2)
                                {
                                  
                                    var model = JsonConvert.DeserializeObject<TaskBreakdownModel>(jsonObjTaskBreakdown);


                
                                     
                                    return View("Add_Task_Breakdown", model);
                                }
                                else
                                {
                    
                                    TempData["message"] = "Data Not Found - Contact Administrator";
                                    return RedirectToAction(redirectTo);
						 
                                }

                            }catch(Exception ex){
                               _logger.LogError(ex,"An exception occurred in - TaskBreakdown / Update_Task_Breakdown, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
              
                                TempData["errMessage"] = "Error while fetching data - Contact Administrator";
                                return RedirectToAction(redirectTo);
                            }

                    }
                    TempData["errMessage"] = "Session Expired";
                    return RedirectToAction("Logout", "users");
                }	
			  [HttpPost()]
				public virtual async Task<string> Update_Task_Breakdown(TaskBreakdownModel model, IFormCollection collection)
				{
					string strReturnMessage = "";
					try
					{
							ModelState.Remove("TaskBreakdownid");
                            ModelState.Remove("craftmyapp_actionmethodname");
                             model.craftmyapp_actionmethodname="Update_Task_Breakdown";
							
							
							if(HttpContext.Session.GetString("TracklyAiloginUserID") != null)
					model.modifieduser =new Guid(HttpContext.Session.GetString("TracklyAiloginUserID"));
					else
					return "Session Expired";
							
                            model.attachment = collection["attachment_existing"];

                            ModelState.Remove("attachment");

							if (ModelState.IsValid)
							{
									TaskBreakdownModelValidator validator = new TaskBreakdownModelValidator();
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
string uploadFileName = System.Text.RegularExpressions.Regex.Replace(filename.Split('.').First(), @"[^0-9a-zA-Z_.]+", "").Replace(" ", String.Empty)+"_"+"TaskBreakdown_" +rnd.Next(1, 10000).ToString() + DateTime.Now.ToString("ddMMyyHHmmss")+ fileExtention;
if (fileExtention != ".")
{
Stream stream = file.OpenReadStream();
string fileURL=await util.fileSystem.UploadFileAsync(stream, Configuration.GetSection("AzureBlobStorageSetttings:folderName").Value, uploadFileName);
if (file.Name == "attachment")
{
uploadFileName = "|" + fileURL +"|";
model.attachment +=  uploadFileName ;
}
}
}

                                        
                                        
                                        strReturnMessage = await ApiClient.Post_ApiValuesGetString(getHttpClient(),"api/TaskBreakdown/Update_Task_Breakdown", model);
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
                      _logger.LogError(ex,"An exception occurred in - TaskBreakdown / Update_Task_Breakdown, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
              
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
public virtual async Task<IActionResult> Remove_Task_Breakdown(string TaskBreakdownid)
			{
				string message = "";
				try
				{
						message = await ApiClient.Get_ApiValues(getHttpClient(), "api/TaskBreakdown/Remove_Task_Breakdown?TaskBreakdownid="+TaskBreakdownid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
						 if(message.Replace("\"","").Contains("201.1"))
						{
							TempData["message"] = "Success";

						}else{
							TempData["errMessage"] = message.Replace("\"","");
						}
						
				
				
				}
				catch (Exception ex)
				{
                     _logger.LogError(ex,"An exception occurred in - TaskBreakdown / Remove_Task_Breakdown, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
              
                
					 TempData["errMessage"] = ex.Message;
					 message = ex.Message;
				}

				string redirectTo="";
						if(HttpContext.Session.GetString("TracklyAirole_JSON") != null){
					DataTable TracklyAirole_JSON =HttpContext.Session.GetSession<DataTable>("TracklyAiroles");
						 DataView dv = new DataView(TracklyAirole_JSON);
						 dv.RowFilter = "controllername='TaskBreakdown' AND viewname='list'";

						if(dv.Count  >0){
						    redirectTo = dv[0]["actionmethodname"] as string;
							 
						}

					}
				
				return RedirectToAction(redirectTo);
			}

			        public virtual IActionResult Added_Task_Breakdown()
			        {
				        return View();
			        }
			        	
			        [HttpGet()]
			        public virtual async Task<string> get_Added_Task_Breakdown(string tenantid
,string verifiedstatus
, int? pagesize=100 , int? pagenumber=0,string searchterm="",string sortFieldsJson="")
			        {
				        
				        return await ApiClient.Get_ApiValues(getHttpClient(), "api/TaskBreakdown/Added_Task_Breakdown?tenantid="+tenantid+"&verifiedstatus="+verifiedstatus+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID")
+ "&pagesize=" + pagesize + "&pagenumber="+ pagenumber + "&searchterm="+ searchterm + "&sort_fields=" + sortFieldsJson);
			        }
			          
											[HttpGet()]
											public virtual async Task<string> get_all_Task(string tenantid,string searchterm, string pagesize="1000", string pagenumber="1")
											{
											 
											return await ApiClient.Get_ApiValues(getHttpClient(), "api/Task/get_all_Task?tenantid="+tenantid+"&searchterm="+searchterm+"&pagesize="+pagesize+"&pagenumber="+pagenumber+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
											}
											 
											[HttpGet()]
											public virtual async Task<string> get_all_users(string tenantid)
											{
											 
											return await ApiClient.Get_ApiValues(getHttpClient(), "api/users/get_all_users?tenantid="+tenantid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
											}
											

                                        public virtual IActionResult MakerDetail_Task_Breakdown()
                                        {
                                            return View();
                                        }

			        public virtual IActionResult Task_Breakdown_for_Review()
			        {
				        return View();
			        }
			        	
			        [HttpGet()]
			        public virtual async Task<string> get_Task_Breakdown_for_Review(string tenantid
,string verifiedstatus
, int? pagesize=100 , int? pagenumber=0,string searchterm="",string sortFieldsJson="")
			        {
				        
				        return await ApiClient.Get_ApiValues(getHttpClient(), "api/TaskBreakdown/Task_Breakdown_for_Review?tenantid="+tenantid+"&verifiedstatus="+verifiedstatus+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID")
+ "&pagesize=" + pagesize + "&pagenumber="+ pagenumber + "&searchterm="+ searchterm + "&sort_fields=" + sortFieldsJson);
			        }
			         

			 
			[HttpGet()]
			public virtual async Task<string> count_of_TaskBreakdown(string tenantid
)
			{
				
				return await ApiClient.Get_ApiValues(getHttpClient(), "api/TaskBreakdown/count_of_TaskBreakdown?tenantid="+tenantid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID")
);
			}
			 

            [HttpPost()]
            public virtual async Task<string> verify_TaskBreakdown([FromBody]TaskBreakdownReviewModel model)
			{
				string message = "";
				try
				{
					 	message = await ApiClient.Post_ApiValuesGetString(getHttpClient(), "api/TaskBreakdown/verify_TaskBreakdown", model);
						if(message.Replace("\"","")=="201.1")
						{
							TempData["message"] = "Success";

						}else{
							TempData["errMessage"] = message.Replace("\"","");
						}

						message=message.Replace("\"","");
						
				
				
				}
				catch (Exception ex)
				{
                    
                      _logger.LogError(ex,"An exception occurred in - TaskBreakdown / verify_TaskBreakdown, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
                  
					 TempData["errMessage"] = ex.Message;
					 message = ex.Message;
				}
 
				
				return message;
			}

                                        public virtual IActionResult CheckerDetail_Task_Breakdown()
                                        {
                                            return View();
                                        }

			        public virtual IActionResult Task_Breakdown_List()
			        {
				        return View();
			        }
			        	
			        [HttpGet()]
			        public virtual async Task<string> get_Task_Breakdown_List(string tenantid
, int? pagesize=100 , int? pagenumber=0,string searchterm="",string sortFieldsJson="")
			        {
				        
				        return await ApiClient.Get_ApiValues(getHttpClient(), "api/TaskBreakdown/Task_Breakdown_List?tenantid="+tenantid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID")
+ "&pagesize=" + pagesize + "&pagenumber="+ pagenumber + "&searchterm="+ searchterm + "&sort_fields=" + sortFieldsJson);
			        }
			         

                                        public virtual IActionResult ApprovedDetail_Task_Breakdown()
                                        {
                                            return View();
                                        }

				
			  public virtual async Task<string> getById_allinfo_TaskBreakdown(string TaskBreakdownid)
			  {
					return await ApiClient.Get_ApiValues(getHttpClient(), "api/TaskBreakdown/getById_allinfo_TaskBreakdown?TaskBreakdownid="+TaskBreakdownid);
					 
			  }
[HttpGet()]
                    public virtual async Task<string> lookup_TaskBreakdown_taskdetails(String tenantid,string searchterm, int? pagesize, int? pagenumber)
                    {
                        
                        return await ApiClient.Get_ApiValues(getHttpClient(), "api/TaskBreakdown/lookup_TaskBreakdown_taskdetails?tenantid="+tenantid+"&searchterm="+searchterm+"&pagesize="+pagesize+"&pagenumber="+pagenumber+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
                    }
[HttpGet()]
			    public virtual async Task<string> lookup_TaskBreakdown_owner(String tenantid)
			    {
                    
				    return await ApiClient.Get_ApiValues(getHttpClient(), "api/TaskBreakdown/lookup_TaskBreakdown_owner?tenantid="+tenantid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
			    }



[HttpGet()]
			public virtual async Task<string> lookup_change_TaskBreakdown_taskdetails(string Taskid)
			{
				return await ApiClient.Get_ApiValues(getHttpClient(), "api/TaskBreakdown/lookup_change_TaskBreakdown_taskdetails?Taskid="+Taskid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
			}



                    
                     
                        

				}


			}
