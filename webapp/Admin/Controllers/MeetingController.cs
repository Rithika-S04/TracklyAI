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
                
                
                
				//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:00:33
				
                
                
                
                
				public class MeetingController : BaseController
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
                    private readonly ILogger<MeetingController> _logger;
                    private static string authProvider = "";
                    
                    StorageUtil util;
					public MeetingController(IConfiguration configuration,IHttpContextAccessor accessor,IOptions<ApiSettings> ApiSettings, IOptions<MailSettings> MailSettings, IWebHostEnvironment env, ILogger<MeetingController> logger):base( configuration)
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
	              

					
			  public virtual IActionResult Add_Meeting()
			  {
					return View();
			  }	
			  [HttpPost()]
			public virtual async Task<string> Add_Meeting(MeetingModel model, IFormCollection collection)
			{
				string strReturnMessage = "";
				
				try
				{
					ModelState.Remove("Meetingid");
					ModelState.Remove("createduser");
                    ModelState.Remove("craftmyapp_actionmethodname");
                    model.craftmyapp_actionmethodname="Add_Meeting";
					if(HttpContext.Session.GetString("TracklyAiloginUserID") != null)
								model.createduser =new Guid(HttpContext.Session.GetString("TracklyAiloginUserID"));
								else
								return "Session Expired";                    
					
                   
					
			 	    
					 if (ModelState.IsValid)
					 {
							 MeetingModelValidator validator = new MeetingModelValidator();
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
								 model.Meetingid =Guid.NewGuid(); 
                                 
                                  
								 
                                 strReturnMessage = await ApiClient.Post_ApiValuesGetString(getHttpClient(),"api/Meeting/Add_Meeting", model);
                                    
								 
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
                 
                 _logger.LogError(ex,"An exception occurred in - Meeting / Add_Meeting, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
               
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

				
			  public virtual async Task<IActionResult> Update_Meeting(string Meetingid)
			  {

                    string redirectTo="";
                    if(HttpContext.Session.GetString("TracklyAirole_JSON") != null){
                            DataTable TracklyAirole_JSON =HttpContext.Session.GetSession<DataTable>("TracklyAiroles");
                            DataView dv = new DataView(TracklyAirole_JSON);
                            dv.RowFilter = "controllername='Meeting' AND viewname='list'";

                            if(dv.Count  >0){
                                redirectTo = dv[0]["actionmethodname"] as string;
							 
                            }

                            try{
                                     var jsonObjMeeting = await ApiClient.Get_ApiValues(getHttpClient(), "api/Meeting/getById_Meeting?Meetingid="+Meetingid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
                                if(jsonObjMeeting.Length > 2)
                                {
                                  
                                    var model = JsonConvert.DeserializeObject<MeetingModel>(jsonObjMeeting);


                
                                     
                                    return View("Add_Meeting", model);
                                }
                                else
                                {
                    
                                    TempData["message"] = "Data Not Found - Contact Administrator";
                                    return RedirectToAction(redirectTo);
						 
                                }

                            }catch(Exception ex){
                               _logger.LogError(ex,"An exception occurred in - Meeting / Update_Meeting, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
              
                                TempData["errMessage"] = "Error while fetching data - Contact Administrator";
                                return RedirectToAction(redirectTo);
                            }

                    }
                    TempData["errMessage"] = "Session Expired";
                    return RedirectToAction("Logout", "users");
                }	
			  [HttpPost()]
				public virtual async Task<string> Update_Meeting(MeetingModel model, IFormCollection collection)
				{
					string strReturnMessage = "";
					try
					{
							ModelState.Remove("Meetingid");
                            ModelState.Remove("craftmyapp_actionmethodname");
                             model.craftmyapp_actionmethodname="Update_Meeting";
							
							
							if(HttpContext.Session.GetString("TracklyAiloginUserID") != null)
					model.modifieduser =new Guid(HttpContext.Session.GetString("TracklyAiloginUserID"));
					else
					return "Session Expired";
							
                            
                            
							if (ModelState.IsValid)
							{
									MeetingModelValidator validator = new MeetingModelValidator();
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
                                        
										
                                        
                                        
                                        strReturnMessage = await ApiClient.Post_ApiValuesGetString(getHttpClient(),"api/Meeting/Update_Meeting", model);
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
                      _logger.LogError(ex,"An exception occurred in - Meeting / Update_Meeting, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
              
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
public virtual async Task<IActionResult> Remove_Meeting(string Meetingid)
			{
				string message = "";
				try
				{
						message = await ApiClient.Get_ApiValues(getHttpClient(), "api/Meeting/Remove_Meeting?Meetingid="+Meetingid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
						 if(message.Replace("\"","").Contains("201.1"))
						{
							TempData["message"] = "Success";

						}else{
							TempData["errMessage"] = message.Replace("\"","");
						}
						
				
				
				}
				catch (Exception ex)
				{
                     _logger.LogError(ex,"An exception occurred in - Meeting / Remove_Meeting, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
              
                
					 TempData["errMessage"] = ex.Message;
					 message = ex.Message;
				}

				string redirectTo="";
						if(HttpContext.Session.GetString("TracklyAirole_JSON") != null){
					DataTable TracklyAirole_JSON =HttpContext.Session.GetSession<DataTable>("TracklyAiroles");
						 DataView dv = new DataView(TracklyAirole_JSON);
						 dv.RowFilter = "controllername='Meeting' AND viewname='list'";

						if(dv.Count  >0){
						    redirectTo = dv[0]["actionmethodname"] as string;
							 
						}

					}
				
				return RedirectToAction(redirectTo);
			}

                                        public virtual IActionResult Detail_Meeting()
                                        {
                                            return View();
                                        }

			public virtual IActionResult Meeting_List()
			{
				return View();
			}
				
			[HttpGet()]
			public virtual async Task<string> get_Meeting_List(string tenantid
)
			{
				
				return await ApiClient.Get_ApiValues(getHttpClient(), "api/Meeting/Meeting_List?tenantid="+tenantid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID")
);
			}
			  
											[HttpGet()]
											public virtual async Task<string> get_all_MeetingType(string tenantid)
											{
											 
											return await ApiClient.Get_ApiValues(getHttpClient(), "api/MeetingType/get_all_MeetingType?tenantid="+tenantid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
											}
											 
											[HttpGet()]
											public virtual async Task<string> get_all_Project(string tenantid,string searchterm, string pagesize="1000", string pagenumber="1")
											{
											 
											return await ApiClient.Get_ApiValues(getHttpClient(), "api/Project/get_all_Project?tenantid="+tenantid+"&searchterm="+searchterm+"&pagesize="+pagesize+"&pagenumber="+pagenumber+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
											}
											 
											[HttpGet()]
											public virtual async Task<string> get_all_ClientInfo(string tenantid)
											{
											 
											return await ApiClient.Get_ApiValues(getHttpClient(), "api/ClientInfo/get_all_ClientInfo?tenantid="+tenantid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
											}
											 
											[HttpGet()]
											public virtual async Task<string> get_all_Milestone(string tenantid,string searchterm, string pagesize="1000", string pagenumber="1")
											{
											 
											return await ApiClient.Get_ApiValues(getHttpClient(), "api/Milestone/get_all_Milestone?tenantid="+tenantid+"&searchterm="+searchterm+"&pagesize="+pagesize+"&pagenumber="+pagenumber+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
											}
											 
											[HttpGet()]
											public virtual async Task<string> get_all_MeetingPlatform(string tenantid)
											{
											 
											return await ApiClient.Get_ApiValues(getHttpClient(), "api/MeetingPlatform/get_all_MeetingPlatform?tenantid="+tenantid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
											}
											

				
			  public virtual async Task<string> getById_allinfo_Meeting(string Meetingid)
			  {
					return await ApiClient.Get_ApiValues(getHttpClient(), "api/Meeting/getById_allinfo_Meeting?Meetingid="+Meetingid);
					 
			  }
[HttpGet()]
			    public virtual async Task<string> lookup_Meeting_meetingtype()
			    {
                    
				    return await ApiClient.Get_ApiValues(getHttpClient(), "api/Meeting/lookup_Meeting_meetingtype?loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
			    }
[HttpGet()]
                    public virtual async Task<string> lookup_Meeting_project(String tenantid,string searchterm, int? pagesize, int? pagenumber)
                    {
                        
                        return await ApiClient.Get_ApiValues(getHttpClient(), "api/Meeting/lookup_Meeting_project?tenantid="+tenantid+"&searchterm="+searchterm+"&pagesize="+pagesize+"&pagenumber="+pagenumber+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
                    }
[HttpGet()]
			    public virtual async Task<string> lookup_Meeting_client(String tenantid)
			    {
                    
				    return await ApiClient.Get_ApiValues(getHttpClient(), "api/Meeting/lookup_Meeting_client?tenantid="+tenantid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
			    }
[HttpGet()]
                    public virtual async Task<string> lookup_Meeting_milestone(String tenantid,String project,string searchterm, int? pagesize, int? pagenumber)
                    {
                        
                        return await ApiClient.Get_ApiValues(getHttpClient(), "api/Meeting/lookup_Meeting_milestone?tenantid="+tenantid+"&project="+project+"&searchterm="+searchterm+"&pagesize="+pagesize+"&pagenumber="+pagenumber+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
                    }
[HttpGet()]
			    public virtual async Task<string> lookup_Meeting_virtualplatform()
			    {
                    
				    return await ApiClient.Get_ApiValues(getHttpClient(), "api/Meeting/lookup_Meeting_virtualplatform?loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
			    }






                    
                     
                        

				}


			}
