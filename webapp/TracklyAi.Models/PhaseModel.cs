namespace TracklyAi.Models{
			using System;
			using System.ComponentModel.DataAnnotations;
			using Microsoft.AspNetCore.Mvc;
			using System.Collections.Generic;
			using FluentValidation;
			using System.Linq;
			//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:00:57
			public class PhaseModel
			{

			 public System.Guid ?Phaseid	{ get; set; }
public System.Guid ?tenantid { get; set; }
public String viewertenantids { get; set; }

public Guid? project	{ get; set; }

[xssFilter]
public string phasename{ get; set; }

[xssFilter]
public string? phasedescription{ get; set; }

[DataType(DataType.Date)][ModelBinder(BinderType = typeof(DateTimeModelBinder))][DisplayFormat(DataFormatString="{0:dd/MM/yyyy}", ApplyFormatInEditMode=true)]public DateTime phasestartdate	{ get; set; }

[DataType(DataType.Date)][ModelBinder(BinderType = typeof(DateTimeModelBinder))][DisplayFormat(DataFormatString="{0:dd/MM/yyyy}", ApplyFormatInEditMode=true)]public DateTime phaseenddate	{ get; set; }

public Guid? phaseowner	{ get; set; }

[xssFilter]
public string priority{ get; set; }

[xssFilter]
public string? status{ get; set; }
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
			

			public class PhaseModelValidator: AbstractValidator<PhaseModel>
			{
					 
					public PhaseModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_Phase", () =>
                                    {
                                        {
RuleFor(m => m.phasename)
.NotEmpty().WithMessage("Phase Name is required")
.MaximumLength(128).WithMessage("The allowed length of Phase Name is 128 characters or fewer")
;

RuleFor(m => m.phasestartdate)
.NotEmpty().WithMessage("Phase Start Date is required")


;
RuleFor(m => m.phaseenddate)
.NotEmpty().WithMessage("Phase End Date is required")


;

RuleFor(m => m.priority)
.NotEmpty().WithMessage("Priority is required")
;

}

                                    });
When(model => model.craftmyapp_actionmethodname == "Update_Phase", () =>
                                    {
                                        {
RuleFor(m => m.phasename)
.NotEmpty().WithMessage("Phase Name is required")
.MaximumLength(128).WithMessage("The allowed length of Phase Name is 128 characters or fewer")
;

RuleFor(m => m.phasestartdate)
.NotEmpty().WithMessage("Phase Start Date is required")


;
RuleFor(m => m.phaseenddate)
.NotEmpty().WithMessage("Phase End Date is required")


;

RuleFor(m => m.priority)
.NotEmpty().WithMessage("Priority is required")
;

}

                                    });

						 
						
					}

			}

                

                

                
 

                

                

        

			}
