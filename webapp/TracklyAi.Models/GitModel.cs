namespace TracklyAi.Models{
			using System;
			using System.ComponentModel.DataAnnotations;
			using Microsoft.AspNetCore.Mvc;
			using System.Collections.Generic;
			using FluentValidation;
			using System.Linq;
			//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:59:00
			public class GitModel
			{

			 public System.Guid ?Gitid	{ get; set; }
public System.Guid ?tenantid { get; set; }
public String viewertenantids { get; set; }

public Guid? project	{ get; set; }

[xssFilter]
public string? projectdescription{ get; set; }

[xssFilter]
public string? status{ get; set; }

public Guid? env	{ get; set; }

public bool isactive	{ get; set; }

[xssFilter]
public string? versioncontrolplatform{ get; set; }

public bool isselfhosted	{ get; set; }

[xssFilter]
public string? gitlabip{ get; set; }

[xssFilter]
public string? gitlabserverpassword{ get; set; }

[xssFilter]
public string? gitlabserverportnumber{ get; set; }

[xssFilter]
public string? giturl{ get; set; }

[xssFilter]
public string? gitusername{ get; set; }

[xssFilter]
public string? gitauthtoken{ get; set; }

[xssFilter]
public string? defaultbranchname{ get; set; }

public bool isprivate	{ get; set; }

[xssFilter]
public string? webhookurl{ get; set; }
public System.Guid ?createduser	{ get; set; }
[DataType(DataType.Date)]
[ModelBinder(BinderType = typeof(DateTimeModelBinder))]
[DisplayFormat(DataFormatString="{0:dd/MM/yyyy}", ApplyFormatInEditMode=true)]
public System.DateTime ?createddate	{ get; set; }
public System.Guid ?modifieduser	{ get; set; }
[DataType(DataType.Date)]
[ModelBinder(BinderType = typeof(DateTimeModelBinder))]
[DisplayFormat(DataFormatString="{0:dd/MM/yyyy}", ApplyFormatInEditMode=true)]
public System.DateTime ?modifieddate	{ get; set; }
public bool isdeleted	{ get; set; }
[xssFilter]
                        [Required(ErrorMessage = "craftmyapp_actionmethodname is required,please pass current action name")]
                        public String craftmyapp_actionmethodname{ get; set; }



			}
			

			public class GitModelValidator: AbstractValidator<GitModel>
			{
					 
					public GitModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_Git", () =>
                                    {
                                        {















}

                                    });
When(model => model.craftmyapp_actionmethodname == "Update_Git", () =>
                                    {
                                        {















}

                                    });

						 
						
					}

			}

                

                

                
 

                

                

        

			}
