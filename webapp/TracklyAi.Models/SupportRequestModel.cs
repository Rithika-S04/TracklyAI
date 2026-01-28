namespace TracklyAi.Models{
			using System;
			using System.ComponentModel.DataAnnotations;
			using Microsoft.AspNetCore.Mvc;
			using System.Collections.Generic;
			using FluentValidation;
			using System.Linq;
			//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:58:35
			public class SupportRequestModel
			{

			 public System.Guid ?SupportRequestid	{ get; set; }
public System.Guid ?tenantid { get; set; }
public String viewertenantids { get; set; }

public Guid? project	{ get; set; }

[xssFilter]
public string? projectdescription{ get; set; }

[xssFilter]
public string? status{ get; set; }

public Guid? projectmodule	{ get; set; }

[xssFilter]
public string? description{ get; set; }

[xssFilter]
public string supportno{ get; set; }

[xssFilter]
public string? supporttitle{ get; set; }

[xssFilter]
public string? supportdescription{ get; set; }

[xssFilter]
										
               public string? attachement{ get; set; }

[xssFilter]
public string? severity{ get; set; }

[DataType(DataType.Date)][ModelBinder(BinderType = typeof(DateTimeModelBinder))][DisplayFormat(DataFormatString="{0:dd/MM/yyyy}", ApplyFormatInEditMode=true)]public DateTime? raiseddate	{ get; set; }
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
			

			public class SupportRequestModelValidator: AbstractValidator<SupportRequestModel>
			{
					 
					public SupportRequestModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_SupportRequest", () =>
                                    {
                                        {




RuleFor(m => m.supportno)
.MaximumLength(256).WithMessage("The allowed length of Support No is 256 characters or fewer")
;




RuleFor(m => m.raiseddate)
.Equal(System.DateTime.Now.Date).WithMessage("Raised Date should be equal to TODAY")

;
}

                                    });
When(model => model.craftmyapp_actionmethodname == "Update_SupportRequest", () =>
                                    {
                                        {




RuleFor(m => m.supportno)
.MaximumLength(256).WithMessage("The allowed length of Support No is 256 characters or fewer")
;




RuleFor(m => m.raiseddate)
.Equal(System.DateTime.Now.Date).WithMessage("Raised Date should be equal to TODAY")

;
}

                                    });

						 
						
					}

			}

                

                

                
 

                

                

        

			}
