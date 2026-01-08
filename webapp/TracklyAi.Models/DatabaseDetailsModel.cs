namespace TracklyAi.Models{
			using System;
			using System.ComponentModel.DataAnnotations;
			using Microsoft.AspNetCore.Mvc;
			using System.Collections.Generic;
			using FluentValidation;
			using System.Linq;
			//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/08/2026 16:46:29
			public class DatabaseDetailsModel
			{

			 public System.Guid ?DatabaseDetailsid	{ get; set; }
public System.Guid ?tenantid { get; set; }
public String viewertenantids { get; set; }

public Guid project	{ get; set; }

[xssFilter]
public string? projectdescription{ get; set; }

[xssFilter]
public string? status{ get; set; }

[xssFilter]
public string environment{ get; set; }

[xssFilter]
public string? databasetype{ get; set; }

public bool isactive	{ get; set; }

[xssFilter]
public string? databaseip{ get; set; }

[xssFilter]
public string? password{ get; set; }

public int? portnumber{ get; set; }

[xssFilter]
public string? connectionstring{ get; set; }

[xssFilter]
public string? verifiedstatus{ get; set; }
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
			

			public class DatabaseDetailsModelValidator: AbstractValidator<DatabaseDetailsModel>
			{
					 
					public DatabaseDetailsModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_Database_Details", () =>
                                    {
                                        {RuleFor(m => m.project)
.NotEmpty().WithMessage("Project is required")
;


RuleFor(m => m.environment)
.NotEmpty().WithMessage("Environment is required")
;




RuleFor(m => m.portnumber)
.LessThanOrEqualTo(99999999).WithMessage("Port Number should be LessThanOrEqualTo 99999999")

;


}

                                    });
When(model => model.craftmyapp_actionmethodname == "Update_Database_Details", () =>
                                    {
                                        {RuleFor(m => m.project)
.NotEmpty().WithMessage("Project is required")
;


RuleFor(m => m.environment)
.NotEmpty().WithMessage("Environment is required")
;




RuleFor(m => m.portnumber)
.LessThanOrEqualTo(99999999).WithMessage("Port Number should be LessThanOrEqualTo 99999999")

;


}

                                    });

						 
						
					}

			}

                

                

                
 

                

                

        

			}
