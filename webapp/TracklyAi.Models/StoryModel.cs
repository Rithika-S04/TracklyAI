namespace TracklyAi.Models{
			using System;
			using System.ComponentModel.DataAnnotations;
			using Microsoft.AspNetCore.Mvc;
			using System.Collections.Generic;
			using FluentValidation;
			using System.Linq;
			//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/09/2026 14:45:02
			public class StoryModel
			{

			 public System.Guid ?Storyid	{ get; set; }
public System.Guid ?tenantid { get; set; }
public String viewertenantids { get; set; }

public Guid project	{ get; set; }

public Guid epic	{ get; set; }

public Guid? requirement	{ get; set; }

public Guid? storyno	{ get; set; }

[xssFilter]
public string? storytitle{ get; set; }

[xssFilter]
public string? storydescription{ get; set; }

[xssFilter]
public string userstorystatement{ get; set; }

[xssFilter]
public string? storystatus{ get; set; }

[xssFilter]
public string? storytype{ get; set; }

public int? priority{ get; set; }

public int? storypoints{ get; set; }

public int? estimatedhours{ get; set; }

[DataType(DataType.Date)][ModelBinder(BinderType = typeof(DateTimeModelBinder))][DisplayFormat(DataFormatString="{0:dd/MM/yyyy}", ApplyFormatInEditMode=true)]public DateTime? duedate	{ get; set; }

[DataType(DataType.Date)][ModelBinder(BinderType = typeof(DateTimeModelBinder))][DisplayFormat(DataFormatString="{0:dd/MM/yyyy}", ApplyFormatInEditMode=true)]public DateTime? startdate	{ get; set; }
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
			

			public class StoryModelValidator: AbstractValidator<StoryModel>
			{
					 
					public StoryModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_Story", () =>
                                    {
                                        {RuleFor(m => m.project)
.NotEmpty().WithMessage("Project is required")
;
RuleFor(m => m.epic)
.NotEmpty().WithMessage("Epic is required")
;




RuleFor(m => m.userstorystatement)
.NotEmpty().WithMessage("User Story Statement is required")
.MaximumLength(1024).WithMessage("The allowed length of User Story Statement is 1024 characters or fewer")
;


RuleFor(m => m.priority)
.LessThanOrEqualTo(99999999).WithMessage("Priority should be LessThanOrEqualTo 99999999")

;
RuleFor(m => m.storypoints)
.LessThanOrEqualTo(99999999).WithMessage("Story Points should be LessThanOrEqualTo 99999999")

;
RuleFor(m => m.estimatedhours)
.LessThanOrEqualTo(99999999).WithMessage("Estimated Hours should be LessThanOrEqualTo 99999999")

;
RuleFor(m => m.duedate)


;
RuleFor(m => m.startdate)


;
}

                                    });
When(model => model.craftmyapp_actionmethodname == "Update_Story", () =>
                                    {
                                        {RuleFor(m => m.project)
.NotEmpty().WithMessage("Project is required")
;
RuleFor(m => m.epic)
.NotEmpty().WithMessage("Epic is required")
;




RuleFor(m => m.userstorystatement)
.NotEmpty().WithMessage("User Story Statement is required")
.MaximumLength(1024).WithMessage("The allowed length of User Story Statement is 1024 characters or fewer")
;


RuleFor(m => m.priority)
.LessThanOrEqualTo(99999999).WithMessage("Priority should be LessThanOrEqualTo 99999999")

;
RuleFor(m => m.storypoints)
.LessThanOrEqualTo(99999999).WithMessage("Story Points should be LessThanOrEqualTo 99999999")

;
RuleFor(m => m.estimatedhours)
.LessThanOrEqualTo(99999999).WithMessage("Estimated Hours should be LessThanOrEqualTo 99999999")

;
RuleFor(m => m.duedate)


;
RuleFor(m => m.startdate)


;
}

                                    });

						 
						
					}

			}

                

                

                
 

                

                

        

			}
