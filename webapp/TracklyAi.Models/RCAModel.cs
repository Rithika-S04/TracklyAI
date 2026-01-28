namespace TracklyAi.Models{
			using System;
			using System.ComponentModel.DataAnnotations;
			using Microsoft.AspNetCore.Mvc;
			using System.Collections.Generic;
			using FluentValidation;
			using System.Linq;
			//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 01/28/2026 04:58:13
			public class RCAModel
			{

			 public System.Guid ?RCAid	{ get; set; }
public System.Guid ?tenantid { get; set; }
public String viewertenantids { get; set; }

[xssFilter]
public string rcano{ get; set; }

public Guid? task	{ get; set; }

public Guid? preparedby	{ get; set; }

[xssFilter]
public string? origintype{ get; set; }

[xssFilter]
public string? phaseintroduced{ get; set; }

[xssFilter]
public string? phasedetected{ get; set; }

[xssFilter]
public string? defectdescription{ get; set; }

[xssFilter]
public string? rootcausetype{ get; set; }

[xssFilter]
public string? rootcausesummary{ get; set; }

[xssFilter]
public string? whyanalysis{ get; set; }

[xssFilter]
public string? contributingfactors{ get; set; }

[xssFilter]
public string? correctiveaction{ get; set; }

[xssFilter]
public string? preventiveaction{ get; set; }

public Guid? reviewedby	{ get; set; }

[xssFilter]
public string? reviewercomments{ get; set; }

[xssFilter]
public string? nextstep{ get; set; }

public int? estimatedhrs{ get; set; }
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
			

			public class RCAModelValidator: AbstractValidator<RCAModel>
			{
					 
					public RCAModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_RCA", () =>
                                    {
                                        {RuleFor(m => m.rcano)
.MaximumLength(256).WithMessage("The allowed length of RCA No is 256 characters or fewer")
;















RuleFor(m => m.estimatedhrs)
.LessThanOrEqualTo(99999999).WithMessage("Estimated Hrs should be LessThanOrEqualTo 99999999")

;
}

                                    });
When(model => model.craftmyapp_actionmethodname == "Update_RCA", () =>
                                    {
                                        {RuleFor(m => m.rcano)
.MaximumLength(256).WithMessage("The allowed length of RCA No is 256 characters or fewer")
;















RuleFor(m => m.estimatedhrs)
.LessThanOrEqualTo(99999999).WithMessage("Estimated Hrs should be LessThanOrEqualTo 99999999")

;
}

                                    });

						 
						
					}

			}

                

                

                
 

                

                

        

			}
