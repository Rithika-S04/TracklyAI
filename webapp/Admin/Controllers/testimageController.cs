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
                
                
                
				//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/10/2026 06:39:54
				
                
                
                
                
				public class testimageController : BaseController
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
                    private readonly ILogger<testimageController> _logger;
                    private static string authProvider = "";
                    
                    StorageUtil util;
					public testimageController(IConfiguration configuration,IHttpContextAccessor accessor,IOptions<ApiSettings> ApiSettings, IOptions<MailSettings> MailSettings, IWebHostEnvironment env, ILogger<testimageController> logger):base( configuration)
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
	              

					
			  public virtual IActionResult Add_testimage()
			  {
					return View();
			  }	
			  [HttpPost()]
			public virtual async Task<string> Add_testimage(testimageModel model, IFormCollection collection)
			{
				string strReturnMessage = "";
				
				try
				{
					ModelState.Remove("testimageid");
					ModelState.Remove("createduser");
                    ModelState.Remove("craftmyapp_actionmethodname");
                    model.craftmyapp_actionmethodname="Add_testimage";
					if(HttpContext.Session.GetString("TracklyAiloginUserID") != null)
								model.createduser =new Guid(HttpContext.Session.GetString("TracklyAiloginUserID"));
								else
								return "Session Expired";
					ModelState.Remove("testany");
ModelState.Remove("testimage");
ModelState.Remove("testdocumet");
ModelState.Remove("testaudio");
ModelState.Remove("testvideo");
ModelState.Remove("testcamere");

					
			 	    model.testany = collection["testany_existing"];
model.testimage = collection["testimage_existing"];
model.testdocumet = collection["testdocumet_existing"];
model.testaudio = collection["testaudio_existing"];
model.testvideo = collection["testvideo_existing"];
model.testcamere = collection["testcamere_existing"];

					 if (ModelState.IsValid)
					 {
							 testimageModelValidator validator = new testimageModelValidator();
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
								 model.testimageid =Guid.NewGuid(); 
                                 
								 var files = Request.Form.Files;
foreach (var file in files) 
{
var filename = ContentDispositionHeaderValue
.Parse(file.ContentDisposition)
.FileName
.Trim('"'); 
string fileExtention = "." + filename.Split('.').Last(); 
Random rnd = new Random();
string uploadFileName = System.Text.RegularExpressions.Regex.Replace(filename.Split('.').First(), @"[^0-9a-zA-Z_.]+", "").Replace(" ", String.Empty)+"_"+"testimage_" +rnd.Next(1, 10000).ToString() + DateTime.Now.ToString("ddMMyyHHmmss")+ fileExtention;
if (fileExtention != ".")
{
Stream stream = file.OpenReadStream();
string fileURL=await util.fileSystem.UploadFileAsync(stream, Configuration.GetSection("AzureBlobStorageSetttings:folderName").Value, uploadFileName);
if (file.Name == "testany")
{
uploadFileName = "|" + fileURL +"|";
model.testany +=  uploadFileName ;
}
if (file.Name == "testimage")
{
uploadFileName = "|" + fileURL +"|";
model.testimage +=  uploadFileName ;
}
if (file.Name == "testdocumet")
{
uploadFileName = "|" + fileURL +"|";
model.testdocumet +=  uploadFileName ;
}
if (file.Name == "testaudio")
{
uploadFileName = "|" + fileURL +"|";
model.testaudio +=  uploadFileName ;
}
if (file.Name == "testvideo")
{
uploadFileName = "|" + fileURL +"|";
model.testvideo +=  uploadFileName ;
}
if (file.Name == "testcamere")
{
uploadFileName = "|" + fileURL +"|";
model.testcamere +=  uploadFileName ;
}
}
}

                                 strReturnMessage = await ApiClient.Post_ApiValuesGetString(getHttpClient(),"api/testimage/Add_testimage", model);
                                    
								 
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
                 
                 _logger.LogError(ex,"An exception occurred in - testimage / Add_testimage, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
               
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

				
			  public virtual async Task<IActionResult> Update_testimage(string testimageid)
			  {

                    string redirectTo="";
                    if(HttpContext.Session.GetString("TracklyAirole_JSON") != null){
                            DataTable TracklyAirole_JSON =HttpContext.Session.GetSession<DataTable>("TracklyAiroles");
                            DataView dv = new DataView(TracklyAirole_JSON);
                            dv.RowFilter = "controllername='testimage' AND viewname='list'";

                            if(dv.Count  >0){
                                redirectTo = dv[0]["actionmethodname"] as string;
							 
                            }

                            try{
                                     var jsonObjtestimage = await ApiClient.Get_ApiValues(getHttpClient(), "api/testimage/getById_testimage?testimageid="+testimageid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
                                if(jsonObjtestimage.Length > 2)
                                {
                                  
                                    var model = JsonConvert.DeserializeObject<testimageModel>(jsonObjtestimage);


                
                                     
                                    return View("Add_testimage", model);
                                }
                                else
                                {
                    
                                    TempData["message"] = "Data Not Found - Contact Administrator";
                                    return RedirectToAction(redirectTo);
						 
                                }

                            }catch(Exception ex){
                               _logger.LogError(ex,"An exception occurred in - testimage / Update_testimage, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
              
                                TempData["errMessage"] = "Error while fetching data - Contact Administrator";
                                return RedirectToAction(redirectTo);
                            }

                    }
                    TempData["errMessage"] = "Session Expired";
                    return RedirectToAction("Logout", "users");
                }	
			  [HttpPost()]
				public virtual async Task<string> Update_testimage(testimageModel model, IFormCollection collection)
				{
					string strReturnMessage = "";
					try
					{
							ModelState.Remove("testimageid");
                            ModelState.Remove("craftmyapp_actionmethodname");
                             model.craftmyapp_actionmethodname="Update_testimage";
							
							
							if(HttpContext.Session.GetString("TracklyAiloginUserID") != null)
					model.modifieduser =new Guid(HttpContext.Session.GetString("TracklyAiloginUserID"));
					else
					return "Session Expired";
							
                            model.testany = collection["testany_existing"];
model.testimage = collection["testimage_existing"];
model.testdocumet = collection["testdocumet_existing"];
model.testaudio = collection["testaudio_existing"];
model.testvideo = collection["testvideo_existing"];
model.testcamere = collection["testcamere_existing"];

                            
							if (ModelState.IsValid)
							{
									testimageModelValidator validator = new testimageModelValidator();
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
string uploadFileName = System.Text.RegularExpressions.Regex.Replace(filename.Split('.').First(), @"[^0-9a-zA-Z_.]+", "").Replace(" ", String.Empty)+"_"+"testimage_" +rnd.Next(1, 10000).ToString() + DateTime.Now.ToString("ddMMyyHHmmss")+ fileExtention;
if (fileExtention != ".")
{
Stream stream = file.OpenReadStream();
string fileURL=await util.fileSystem.UploadFileAsync(stream, Configuration.GetSection("AzureBlobStorageSetttings:folderName").Value, uploadFileName);
if (file.Name == "testany")
{
uploadFileName = "|" + fileURL +"|";
model.testany +=  uploadFileName ;
}
if (file.Name == "testimage")
{
uploadFileName = "|" + fileURL +"|";
model.testimage +=  uploadFileName ;
}
if (file.Name == "testdocumet")
{
uploadFileName = "|" + fileURL +"|";
model.testdocumet +=  uploadFileName ;
}
if (file.Name == "testaudio")
{
uploadFileName = "|" + fileURL +"|";
model.testaudio +=  uploadFileName ;
}
if (file.Name == "testvideo")
{
uploadFileName = "|" + fileURL +"|";
model.testvideo +=  uploadFileName ;
}
if (file.Name == "testcamere")
{
uploadFileName = "|" + fileURL +"|";
model.testcamere +=  uploadFileName ;
}
}
}

                                        
                                        
                                        strReturnMessage = await ApiClient.Post_ApiValuesGetString(getHttpClient(),"api/testimage/Update_testimage", model);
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
                      _logger.LogError(ex,"An exception occurred in - testimage / Update_testimage, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
              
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
public virtual async Task<IActionResult> Remove_testimage(string testimageid)
			{
				string message = "";
				try
				{
						message = await ApiClient.Get_ApiValues(getHttpClient(), "api/testimage/Remove_testimage?testimageid="+testimageid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID"));
						 if(message.Replace("\"","").Contains("201.1"))
						{
							TempData["message"] = "Success";

						}else{
							TempData["errMessage"] = message.Replace("\"","");
						}
						
				
				
				}
				catch (Exception ex)
				{
                     _logger.LogError(ex,"An exception occurred in - testimage / Remove_testimage, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
              
                
					 TempData["errMessage"] = ex.Message;
					 message = ex.Message;
				}

				string redirectTo="";
						if(HttpContext.Session.GetString("TracklyAirole_JSON") != null){
					DataTable TracklyAirole_JSON =HttpContext.Session.GetSession<DataTable>("TracklyAiroles");
						 DataView dv = new DataView(TracklyAirole_JSON);
						 dv.RowFilter = "controllername='testimage' AND viewname='list'";

						if(dv.Count  >0){
						    redirectTo = dv[0]["actionmethodname"] as string;
							 
						}

					}
				
				return RedirectToAction(redirectTo);
			}

                                        public virtual IActionResult Detail_testimage()
                                        {
                                            return View();
                                        }

			public virtual IActionResult testimage_List()
			{
				return View();
			}
				
			[HttpGet()]
			public virtual async Task<string> get_testimage_List(string tenantid
)
			{
				
				return await ApiClient.Get_ApiValues(getHttpClient(), "api/testimage/testimage_List?tenantid="+tenantid+"&loginUserID="+HttpContext.Session.GetString("TracklyAiloginUserID")
);
			}
			 

				
			  public virtual async Task<string> getById_allinfo_testimage(string testimageid)
			  {
					return await ApiClient.Get_ApiValues(getHttpClient(), "api/testimage/getById_allinfo_testimage?testimageid="+testimageid);
					 
			  }






                    
                     
                        

				}


			}
