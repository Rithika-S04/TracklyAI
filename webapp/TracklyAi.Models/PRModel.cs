namespace TracklyAi.Models{
			using System;
			using System.ComponentModel.DataAnnotations;
			using Microsoft.AspNetCore.Mvc;
			using System.Collections.Generic;
			using FluentValidation;
			using System.Linq;
			//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:58:40
			public class PRModel
			{

			 public System.Guid ?PRid	{ get; set; }
public System.Guid ?tenantid { get; set; }
public String viewertenantids { get; set; }

[xssFilter]
public string sourcebranch{ get; set; }

[xssFilter]
public string targetbranch{ get; set; }

[xssFilter]
public string title{ get; set; }

[xssFilter]
public string description{ get; set; }

[xssFilter]
public string? assignee{ get; set; }

[xssFilter]
public string? reviewer{ get; set; }

[xssFilter]
public string? label{ get; set; }

[xssFilter]
public string? mergecanstart{ get; set; }

[DataType(DataType.DateTime)][ModelBinder(BinderType = typeof(DateTimeModelBinder))][DisplayFormat(DataFormatString="{0:dd/MM/yyyy HH:mm}", ApplyFormatInEditMode=true)]public DateTime? scheduleddate	{ get; set; }

[xssFilter]
public string? commits{ get; set; }

[xssFilter]
public string? changes{ get; set; }

[xssFilter]
public string? reviewcomment{ get; set; }

[xssFilter]
public string? mergedby{ get; set; }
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
			

			public class PRModelValidator: AbstractValidator<PRModel>
			{
					 
					public PRModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_PR", () =>
                                    {
                                        {RuleFor(m => m.sourcebranch)
.NotEmpty().WithMessage("Source Branch is required")
.MaximumLength(128).WithMessage("The allowed length of Source Branch is 128 characters or fewer")
;
RuleFor(m => m.targetbranch)
.NotEmpty().WithMessage("Target Branch is required")
.MaximumLength(128).WithMessage("The allowed length of Target Branch is 128 characters or fewer")
;
RuleFor(m => m.title)
.NotEmpty().WithMessage("Title is required")
.MaximumLength(128).WithMessage("The allowed length of Title is 128 characters or fewer")
;
RuleFor(m => m.description)
.NotEmpty().WithMessage("Description is required")
.MaximumLength(1024).WithMessage("The allowed length of Description is 1024 characters or fewer")
;









}

                                    });
When(model => model.craftmyapp_actionmethodname == "Update_PR", () =>
                                    {
                                        {RuleFor(m => m.sourcebranch)
.NotEmpty().WithMessage("Source Branch is required")
.MaximumLength(128).WithMessage("The allowed length of Source Branch is 128 characters or fewer")
;
RuleFor(m => m.targetbranch)
.NotEmpty().WithMessage("Target Branch is required")
.MaximumLength(128).WithMessage("The allowed length of Target Branch is 128 characters or fewer")
;
RuleFor(m => m.title)
.NotEmpty().WithMessage("Title is required")
.MaximumLength(128).WithMessage("The allowed length of Title is 128 characters or fewer")
;
RuleFor(m => m.description)
.NotEmpty().WithMessage("Description is required")
.MaximumLength(1024).WithMessage("The allowed length of Description is 1024 characters or fewer")
;









}

                                    });

						 
						
					}

			}

                

                

                
 

                

                

        

			}
