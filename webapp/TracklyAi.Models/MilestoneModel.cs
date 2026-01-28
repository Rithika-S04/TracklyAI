namespace TracklyAi.Models{
			using System;
			using System.ComponentModel.DataAnnotations;
			using Microsoft.AspNetCore.Mvc;
			using System.Collections.Generic;
			using FluentValidation;
			using System.Linq;
			//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:00:24
			public class MilestoneModel
			{

			 public System.Guid ?Milestoneid	{ get; set; }
public System.Guid ?tenantid { get; set; }
public String viewertenantids { get; set; }

public Guid? project	{ get; set; }

[xssFilter]
public string milestoneno{ get; set; }

[xssFilter]
public string milestonename{ get; set; }

[xssFilter]
public string? milestonedescription{ get; set; }

[DataType(DataType.Date)][ModelBinder(BinderType = typeof(DateTimeModelBinder))][DisplayFormat(DataFormatString="{0:dd/MM/yyyy}", ApplyFormatInEditMode=true)]public DateTime milestonestartdate	{ get; set; }

[DataType(DataType.Date)][ModelBinder(BinderType = typeof(DateTimeModelBinder))][DisplayFormat(DataFormatString="{0:dd/MM/yyyy}", ApplyFormatInEditMode=true)]public DateTime milestoneduedate	{ get; set; }

[xssFilter]
public string? assignedto{ get; set; }

[xssFilter]
public string? priority{ get; set; }

[xssFilter]
public string milestonestatus{ get; set; }

[xssFilter]
										
               public string? milestoneattachment{ get; set; }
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
			

			public class MilestoneModelValidator: AbstractValidator<MilestoneModel>
			{
					 
					public MilestoneModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_Milestone", () =>
                                    {
                                        {
RuleFor(m => m.milestoneno)
.MaximumLength(256).WithMessage("The allowed length of Milestone No is 256 characters or fewer")
;
RuleFor(m => m.milestonename)
.NotEmpty().WithMessage("Milestone Name is required")
.MaximumLength(128).WithMessage("The allowed length of Milestone Name is 128 characters or fewer")
;

RuleFor(m => m.milestonestartdate)
.NotEmpty().WithMessage("Milestone Start Date is required")


;
RuleFor(m => m.milestoneduedate)
.NotEmpty().WithMessage("Milestone Due Date is required")


;


RuleFor(m => m.milestonestatus)
.NotEmpty().WithMessage("Milestone Status is required")
;

}

                                    });
When(model => model.craftmyapp_actionmethodname == "Update_Milestone", () =>
                                    {
                                        {
RuleFor(m => m.milestoneno)
.MaximumLength(256).WithMessage("The allowed length of Milestone No is 256 characters or fewer")
;
RuleFor(m => m.milestonename)
.NotEmpty().WithMessage("Milestone Name is required")
.MaximumLength(128).WithMessage("The allowed length of Milestone Name is 128 characters or fewer")
;

RuleFor(m => m.milestonestartdate)
.NotEmpty().WithMessage("Milestone Start Date is required")


;
RuleFor(m => m.milestoneduedate)
.NotEmpty().WithMessage("Milestone Due Date is required")


;


RuleFor(m => m.milestonestatus)
.NotEmpty().WithMessage("Milestone Status is required")
;

}

                                    });

						 
						
					}

			}

                

                

                
 

                

                

        

			}
