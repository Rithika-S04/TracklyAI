namespace TracklyAi.Models{
			using System;
			using System.ComponentModel.DataAnnotations;
			using Microsoft.AspNetCore.Mvc;
			using System.Collections.Generic;
			using FluentValidation;
			using System.Linq;
			//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/09/2026 08:53:47
			public class SprintModel
			{

			 public System.Guid ?Sprintid	{ get; set; }
public System.Guid ?tenantid { get; set; }
public String viewertenantids { get; set; }

public Guid? project	{ get; set; }

[xssFilter]
public string sprintno{ get; set; }

[xssFilter]
public string sprintname{ get; set; }

[DataType(DataType.Date)][ModelBinder(BinderType = typeof(DateTimeModelBinder))][DisplayFormat(DataFormatString="{0:dd/MM/yyyy}", ApplyFormatInEditMode=true)]public DateTime sprintstartdate	{ get; set; }

[DataType(DataType.Date)][ModelBinder(BinderType = typeof(DateTimeModelBinder))][DisplayFormat(DataFormatString="{0:dd/MM/yyyy}", ApplyFormatInEditMode=true)]public DateTime sprintenddate	{ get; set; }

[xssFilter]
public string sprintgoal{ get; set; }

public int? sprintvelocity{ get; set; }

[xssFilter]
public string? sprintstatus{ get; set; }

[xssFilter]
public string? teammember{ get; set; }

[xssFilter]
public string? retrospectivenote{ get; set; }

[DataType(DataType.Date)][ModelBinder(BinderType = typeof(DateTimeModelBinder))][DisplayFormat(DataFormatString="{0:dd/MM/yyyy}", ApplyFormatInEditMode=true)]public DateTime? sprintreviewdate	{ get; set; }

[xssFilter]
public string? epic{ get; set; }

[xssFilter]
public string? story{ get; set; }

[xssFilter]
public string? task{ get; set; }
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
			

			public class SprintModelValidator: AbstractValidator<SprintModel>
			{
					 
					public SprintModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_Sprint", () =>
                                    {
                                        {
RuleFor(m => m.sprintno)
.MaximumLength(256).WithMessage("The allowed length of Sprint No is 256 characters or fewer")
;
RuleFor(m => m.sprintname)
.NotEmpty().WithMessage("Sprint Name is required")
.MaximumLength(128).WithMessage("The allowed length of Sprint Name is 128 characters or fewer")
;
RuleFor(m => m.sprintstartdate)
.NotEmpty().WithMessage("Sprint Start Date is required")


;
RuleFor(m => m.sprintenddate)
.NotEmpty().WithMessage("Sprint End Date is required")


;
RuleFor(m => m.sprintgoal)
.NotEmpty().WithMessage("Sprint Goal is required")
.MaximumLength(1024).WithMessage("The allowed length of Sprint Goal is 1024 characters or fewer")
;
RuleFor(m => m.sprintvelocity)
.LessThanOrEqualTo(99999999).WithMessage("Sprint Velocity should be LessThanOrEqualTo 99999999")

;



RuleFor(m => m.sprintreviewdate)


;



}

                                    });
When(model => model.craftmyapp_actionmethodname == "Update_Sprint", () =>
                                    {
                                        {
RuleFor(m => m.sprintno)
.MaximumLength(256).WithMessage("The allowed length of Sprint No is 256 characters or fewer")
;
RuleFor(m => m.sprintname)
.NotEmpty().WithMessage("Sprint Name is required")
.MaximumLength(128).WithMessage("The allowed length of Sprint Name is 128 characters or fewer")
;
RuleFor(m => m.sprintstartdate)
.NotEmpty().WithMessage("Sprint Start Date is required")


;
RuleFor(m => m.sprintenddate)
.NotEmpty().WithMessage("Sprint End Date is required")


;
RuleFor(m => m.sprintgoal)
.NotEmpty().WithMessage("Sprint Goal is required")
.MaximumLength(1024).WithMessage("The allowed length of Sprint Goal is 1024 characters or fewer")
;
RuleFor(m => m.sprintvelocity)
.LessThanOrEqualTo(99999999).WithMessage("Sprint Velocity should be LessThanOrEqualTo 99999999")

;



RuleFor(m => m.sprintreviewdate)


;



}

                                    });

						 
						
					}

			}

                

                

                
 

                

                

        

			}
