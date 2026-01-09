namespace TracklyAi.Models{
			using System;
			using System.ComponentModel.DataAnnotations;
			using Microsoft.AspNetCore.Mvc;
			using System.Collections.Generic;
			using FluentValidation;
			using System.Linq;
			//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/09/2026 07:29:33
			public class EpicModel
			{

			 public System.Guid ?Epicid	{ get; set; }
public System.Guid ?tenantid { get; set; }
public String viewertenantids { get; set; }

public Guid? project	{ get; set; }

public Guid? phase	{ get; set; }

public Guid? milestone	{ get; set; }

public Guid? requirement	{ get; set; }

[xssFilter]
public string? linkedrequirement{ get; set; }

[xssFilter]
public string epicno{ get; set; }

[xssFilter]
public string epicname{ get; set; }

[xssFilter]
public string? epicdescription{ get; set; }

[xssFilter]
public string epicpriority{ get; set; }

[xssFilter]
public string epicstatus{ get; set; }

public Guid? epicowner	{ get; set; }

[DataType(DataType.Date)][ModelBinder(BinderType = typeof(DateTimeModelBinder))][DisplayFormat(DataFormatString="{0:dd/MM/yyyy}", ApplyFormatInEditMode=true)]public DateTime? epicstartdate	{ get; set; }

[DataType(DataType.Date)][ModelBinder(BinderType = typeof(DateTimeModelBinder))][DisplayFormat(DataFormatString="{0:dd/MM/yyyy}", ApplyFormatInEditMode=true)]public DateTime? epicduedate	{ get; set; }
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
			

			public class EpicModelValidator: AbstractValidator<EpicModel>
			{
					 
					public EpicModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_Epic", () =>
                                    {
                                        {




RuleFor(m => m.epicno)
.MaximumLength(256).WithMessage("The allowed length of Epic No is 256 characters or fewer")
;
RuleFor(m => m.epicname)
.NotEmpty().WithMessage("Epic Name is required")
.MaximumLength(128).WithMessage("The allowed length of Epic Name is 128 characters or fewer")
;

RuleFor(m => m.epicpriority)
.NotEmpty().WithMessage("Epic Priority is required")
;
RuleFor(m => m.epicstatus)
.NotEmpty().WithMessage("Epic Status is required")
;

RuleFor(m => m.epicstartdate)


;
RuleFor(m => m.epicduedate)


;
}

                                    });
When(model => model.craftmyapp_actionmethodname == "Update_Epic", () =>
                                    {
                                        {




RuleFor(m => m.epicno)
.MaximumLength(256).WithMessage("The allowed length of Epic No is 256 characters or fewer")
;
RuleFor(m => m.epicname)
.NotEmpty().WithMessage("Epic Name is required")
.MaximumLength(128).WithMessage("The allowed length of Epic Name is 128 characters or fewer")
;

RuleFor(m => m.epicpriority)
.NotEmpty().WithMessage("Epic Priority is required")
;
RuleFor(m => m.epicstatus)
.NotEmpty().WithMessage("Epic Status is required")
;

RuleFor(m => m.epicstartdate)


;
RuleFor(m => m.epicduedate)


;
}

                                    });

						 
						
					}

			}

                

                

                
 

                

                

        

			}
