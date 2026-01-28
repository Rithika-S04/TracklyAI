namespace TracklyAi.Models{
			using System;
			using System.ComponentModel.DataAnnotations;
			using Microsoft.AspNetCore.Mvc;
			using System.Collections.Generic;
			using FluentValidation;
			using System.Linq;
			//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 05:01:18
			public class RequirementModel
			{

			 public System.Guid ?Requirementid	{ get; set; }
public System.Guid ?tenantid { get; set; }
public String viewertenantids { get; set; }

public Guid project	{ get; set; }

[xssFilter]
public string requirementno{ get; set; }

[xssFilter]
public string requirementtitle{ get; set; }

[xssFilter]
public string? requirementtype{ get; set; }

[xssFilter]
public string requirementdescription{ get; set; }

[xssFilter]
public string? detailedspecification{ get; set; }

[xssFilter]
public string? linkedrequirement{ get; set; }

[xssFilter]
public string? sourcetype{ get; set; }

[xssFilter]
public string sourcedetail{ get; set; }

public Guid submittedby	{ get; set; }

[DataType(DataType.DateTime)][ModelBinder(BinderType = typeof(DateTimeModelBinder))][DisplayFormat(DataFormatString="{0:dd/MM/yyyy HH:mm}", ApplyFormatInEditMode=true)]public DateTime submitteddate	{ get; set; }

[xssFilter]
public string prioritylevel{ get; set; }

public int businessvalue{ get; set; }

[xssFilter]
public string businessimpact{ get; set; }

[xssFilter]
public string status{ get; set; }

[xssFilter]
public string scopein{ get; set; }

[xssFilter]
public string complexity{ get; set; }

public int? estimatedefforthour{ get; set; }

[xssFilter]
public string? stakeholder{ get; set; }

public Guid? primarystakeholder	{ get; set; }

public Guid? businessowner	{ get; set; }

public Guid? technicalowner	{ get; set; }

[xssFilter]
public string? rishlevel{ get; set; }

[xssFilter]
public string? riskdescription{ get; set; }

[xssFilter]
public string? constraintsin{ get; set; }

[xssFilter]
public string? assumptions{ get; set; }

[xssFilter]
										
               public string? attachment{ get; set; }
public ICollection <Requirement_referenceslinkModel> referenceslink { get; set; }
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
			

			public class RequirementModelValidator: AbstractValidator<RequirementModel>
			{
					 
					public RequirementModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_Requirement", () =>
                                    {
                                        {RuleFor(m => m.project)
.NotEmpty().WithMessage("Project is required")
;
RuleFor(m => m.requirementno)
.MaximumLength(256).WithMessage("The allowed length of Requirement No is 256 characters or fewer")
;
RuleFor(m => m.requirementtitle)
.NotEmpty().WithMessage("Requirement Title is required")
.MaximumLength(128).WithMessage("The allowed length of Requirement Title is 128 characters or fewer")
;

RuleFor(m => m.requirementdescription)
.NotEmpty().WithMessage("Requirement Description is required")
.MaximumLength(1024).WithMessage("The allowed length of Requirement Description is 1024 characters or fewer")
;



RuleFor(m => m.sourcedetail)
.NotEmpty().WithMessage("Source Details is required")
.MaximumLength(128).WithMessage("The allowed length of Source Details is 128 characters or fewer")
;
RuleFor(m => m.submittedby)
.NotEmpty().WithMessage("Submitted By is required")
;
RuleFor(m => m.submitteddate)
.NotEmpty().WithMessage("Submitted Date is required")
;
RuleFor(m => m.prioritylevel)
.NotEmpty().WithMessage("Priority Level is required")
;
RuleFor(m => m.businessvalue)
.NotNull().WithMessage("Business Value is required")
.LessThanOrEqualTo(99999999).WithMessage("Business Value should be LessThanOrEqualTo 99999999")

;
RuleFor(m => m.businessimpact)
.NotEmpty().WithMessage("Business Impact is required")
;
RuleFor(m => m.status)
.NotEmpty().WithMessage("Status is required")
;
RuleFor(m => m.scopein)
.NotEmpty().WithMessage("Scope In is required")
;
RuleFor(m => m.complexity)
.NotEmpty().WithMessage("Complexity is required")
;
RuleFor(m => m.estimatedefforthour)
.LessThanOrEqualTo(99999999).WithMessage("Estimated Effort Hours should be LessThanOrEqualTo 99999999")

;









}

                                    });
When(model => model.craftmyapp_actionmethodname == "Update_Requirement", () =>
                                    {
                                        {RuleFor(m => m.project)
.NotEmpty().WithMessage("Project is required")
;
RuleFor(m => m.requirementno)
.MaximumLength(256).WithMessage("The allowed length of Requirement No is 256 characters or fewer")
;
RuleFor(m => m.requirementtitle)
.NotEmpty().WithMessage("Requirement Title is required")
.MaximumLength(128).WithMessage("The allowed length of Requirement Title is 128 characters or fewer")
;

RuleFor(m => m.requirementdescription)
.NotEmpty().WithMessage("Requirement Description is required")
.MaximumLength(1024).WithMessage("The allowed length of Requirement Description is 1024 characters or fewer")
;



RuleFor(m => m.sourcedetail)
.NotEmpty().WithMessage("Source Details is required")
.MaximumLength(128).WithMessage("The allowed length of Source Details is 128 characters or fewer")
;
RuleFor(m => m.submittedby)
.NotEmpty().WithMessage("Submitted By is required")
;
RuleFor(m => m.submitteddate)
.NotEmpty().WithMessage("Submitted Date is required")
;
RuleFor(m => m.prioritylevel)
.NotEmpty().WithMessage("Priority Level is required")
;
RuleFor(m => m.businessvalue)
.NotNull().WithMessage("Business Value is required")
.LessThanOrEqualTo(99999999).WithMessage("Business Value should be LessThanOrEqualTo 99999999")

;
RuleFor(m => m.businessimpact)
.NotEmpty().WithMessage("Business Impact is required")
;
RuleFor(m => m.status)
.NotEmpty().WithMessage("Status is required")
;
RuleFor(m => m.scopein)
.NotEmpty().WithMessage("Scope In is required")
;
RuleFor(m => m.complexity)
.NotEmpty().WithMessage("Complexity is required")
;
RuleFor(m => m.estimatedefforthour)
.LessThanOrEqualTo(99999999).WithMessage("Estimated Effort Hours should be LessThanOrEqualTo 99999999")

;









}

                                    });

						 RuleForEach(x => x.referenceslink).SetValidator(new Requirement_referenceslinkModelValidator());

						
					}

			}

                
			 public class Requirement_referenceslinkModel
			{

			 

public string? referencename{ get; set; }


public string? url{ get; set; }
public string craftmyapp_actionmethodname{ get; set; }
public string cma_client_row_id{ get; set; }
public int? record_order{ get; set; }
public System.Guid ?Requirement_referenceslinkid { get; set; }
public System.Guid ?Requirementid { get; set; }



			}
			

			public class Requirement_referenceslinkModelValidator: AbstractValidator<Requirement_referenceslinkModel>
			{
				   
					public Requirement_referenceslinkModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_Requirement", () =>
                                                {
                                                    {}

                                                });
When(model => model.craftmyapp_actionmethodname == "Update_Requirement", () =>
                                                {
                                                    {}

                                                });

						
					}

			}




                

                
 

                

                

        

			}
